import CaLaw.Rules.NonRefundableCredits
import CaLaw.Semantics.NextOther

namespace CaLaw.Semantics.NextOtherNonRefundableCredits
open CaLaw.Semantics.NextOther CaLaw.Rules
set_option maxRecDepth 8192
set_option maxHeartbeats 1000000

namespace rule_ITA_117_1_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_117_1_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the amount is a specified amount listed in s. 117.1(2) (for this slice: the $12,298 in A and the $15,000 in F(d) of s. 118(1.1), each dollar amount in s. 117(2), the $6,408 and $25,921 of s. 118(2), the $1,000 of s. 118(10), the $1,813 of s. 118.2(1), and the $6,000, $3,500 and $2,050 of s. 118.3(1))" = true ∧
    x.premise "priorAmt is the amount that would, but for s. 117.1(3), be the amount used for the preceding taxation year" = true ∧
    x.premise "cpiFactor is (A/B) - 1, adjusted as prescribed and rounded to the nearest one-thousandth, halfway rounded up" = true ∧
    x.defeats "118(1.1)" = false ∧
    x.defeats "118(2)" = false ∧
    x.defeats "118(10)" = false ∧
    x.defeats "118.2(1)" = false ∧
    x.defeats "118.3(1)" = false ∧
    x.candidate "Annual indexation: each specified amount in relation to tax payable under Part I or Part I.2 for a taxation year is adjusted so that the amount used for the year is the total of (a) the amount that would, but for subsection (3), be the amount used for the preceding taxation year, and (b) that amount multiplied by the factor (A/B) - 1, where A and B are the Consumer Price Index for the 12 month periods ended September 30 before the year and the period before that, adjusted as prescribed and rounded to the nearest one-thousandth. In the typed formula, priorAmt is the preceding year's unrounded amount and cpiFactor carries the precomputed prescribed and rounded (A/B) - 1 factor, because Expr has no division by a variable and no rounding operator. The rounding to the nearest dollar in s. 117.1(3), the Consumer Price Index of s. 117.1(4), the prescribed adjustment, and the indexation of the s. 117(2) amounts that the basic personal amount's phase-out uses (s. 117.1(2)(d)) are not encoded: the typed basic personal amount formula in ITA-118-1.1 evaluates at the printed amounts." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_117_1_1, and_assoc]

end rule_ITA_117_1_1

namespace rule_ITA_117_1_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_117_1_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(d) each of the amounts expressed in dollars in subsection 117(2) is a specified amount" = true ∧
    x.premise "(f) the amount of $12,298 in the description of A in subsection 118(1.1) is a specified amount" = true ∧
    x.premise "(g) the amount of $15,000 in paragraph (d) of the description of F in subsection 118(1.1) is a specified amount" = true ∧
    x.premise "(h) each of the amounts expressed in dollars in subsection 118(2) is a specified amount" = true ∧
    x.premise "(i) the amount of $1,000 referred to in subsection 118(10) is a specified amount" = true ∧
    x.premise "(k) each of the amounts expressed in dollars in subsection 118.2(1) is a specified amount" = true ∧
    x.premise "(l) each of the amounts expressed in dollars in subsection 118.3(1) is a specified amount" = true ∧
    x.candidate "Section 117.1(2) lists the specified amounts that s. 117.1(1) indexes. Of them, this slice relies on (d) each dollar amount in s. 117(2), (f) the $12,298 in the description of A in s. 118(1.1), and (g) the $15,000 in paragraph (d) of the description of F in s. 118(1.1). Also relied on: (h) each dollar amount in s. 118(2) ($6,408 and $25,921), (i) the $1,000 in s. 118(10), (k) each dollar amount in s. 118.2(1) (the $1,813 in C and F; the dollar amounts in s. 118.2(2), such as $10,000, $20,000, $2,000 and $5,000, are not in subsection (1) and are not indexed) and (l) each dollar amount in s. 118.3(1) ($6,000, $3,500 and $2,050). Not listed, hence not indexed: the $200 and the percentages in s. 118(11), and the dollar amounts of ss. 118.02 to 118.07 (for example the $500, the $10,000 and the $6,000). Only (f) to (i) are quoted, and (k) and (l) are in the conditions; the other paragraphs of s. 117.1(2) are outside this slice. Named, not encoded: (e) each of the amounts expressed in dollars in the description of B in s. 118(1) (the $2,150 of C and D, which ITA-118-1-A and ITA-118-1-B take as nil, and the $6,883 and $16,163 of paragraph (d), the Canada caregiver credit, held by claim #60), and, whose provisions lie outside this block, (a) the $300 in subparagraph 6(1)(b)(v.1), (c) the $625,000 in paragraph 110.6(2)(a), (n) the $2,500 in subsection 122.51(1), (p) the $14,000 in subsection 122.7(1.3), (q) the $1,395 and $2,403 in subsection 122.7(2) and (r) the $720 in subsection 122.7(3); paragraphs (b), (b.1), (j), (m), (m.1), (o), (s) and (t) are likewise not relied on." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_117_1_2, and_assoc]

end rule_ITA_117_1_2

namespace rule_ITA_118_1_C

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_C x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual computing the tax payable under Part I for a taxation year" = true ∧
    x.premise "the individual is not entitled to a deduction because of paragraph 118(1)(a) or (b)" = true ∧
    x.premise "A is the appropriate percentage for the year, taken at 14% (s. 248(1) with s. 117(2)(a)), not an encoded definition in this slice" = true ∧
    x.premise "the amount deducted for the basic personal amount is the appropriate percentage multiplied by the basic personal amount for the year (input bpa)" = true ∧
    x.defeats "118(1)(a)" = false ∧
    x.defeats "118(1)(b)" = false ∧
    x.invoked "Single status: in computing tax payable under Part I, an individual may deduct the amount A x B of s. 118(1), where A is the appropriate percentage for the year and B includes, in the case of an individual who is not entitled to a deduction because of paragraph (a) or (b), the basic personal amount of the individual for the year. The typed formula is the credit on that B: the appropriate percentage (s. 248(1): the lowest percentage in s. 117(2), which is 14% under s. 117(2)(a)) times the basic personal amount, carried as the input bpa (the value of ITA-118-1.1). Paragraphs (a) and (b), which this paragraph yields to, are ITA-118-1-A and ITA-118-1-B; paragraphs (b.1), (d) and (e) (held by claim #60) and the s. 248(1) definition of appropriate percentage are not encoded here." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_C, and_assoc]

end rule_ITA_118_1_C

namespace rule_ITA_118_1_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "A is $12,298" = true ∧
    x.premise "F is $15,000 for the 2023 and subsequent taxation years ($13,229 for 2020, $13,808 for 2021, $14,398 for 2022); G is the amount determined for A; D is the amount determined for C" = true ∧
    x.premise "E is nil if the individual's income for the year is less than or equal to the first dollar amount for the year referred to in paragraph 117(2)(d) ($177,882)" = true ∧
    x.premise "in any other case E is the lesser of 1 and (H - I)/J, H being the individual's income for the year, I the first dollar amount referred to in paragraph 117(2)(d), J = K - L, K the first dollar amount referred to in paragraph 117(2)(e) ($253,414) and L the amount determined for I" = true ∧
    x.premise "the dollar amounts are specified amounts indexed by s. 117.1 (ITA-117.1-1), not applied in the typed formula" = true ∧
    x.premise "income for the year (input inc) is read under s. 118(4)(a.2), as if no amount were deductible under paragraph 20(1)(ww); paragraph (a.2) is not encoded (claim #60), and whether it reaches H of this definition is a recorded reading, not an encoded rule" = true ∧
    x.candidate "For s. 118(1), the basic personal amount of an individual for a taxation year is A + B, where A is $12,298 and B is C - D x E, with C = F - G, F being $15,000 for the 2023 and subsequent taxation years (the earlier years' $13,229, $13,808 and $14,398 are for 2020 to 2022), G = A, D = C, and E the phase-out ratio: nil if the individual's income for the year is at or below the first dollar amount in s. 117(2)(d) ($177,882), otherwise the lesser of 1 and (H - I)/J, where H is the individual's income for the year, I is that first dollar amount, and J = K - L, K being the first dollar amount in s. 117(2)(e) ($253,414) and L = I. The result is $15,000 at or below $177,882 and $12,298 at or above $253,414. The typed formula takes the individual's income for the year as the input inc (note: income for the year, not taxable income), uses the printed amounts without indexation (see ITA-117.1-1), and states J as the literal 75,532 because Expr cannot divide by an expression. The Act does not define first dollar amount; it is read as the lower limit of the s. 117(2)(d) and (e) bands, per the phrase's own reference. Income for the year is read with s. 118(4)(a.2) (held by claim #60, not encoded): s. 118(4) applies \"for the purposes of subsection 118(1)\", s. 118(1.1) defines a term \"for the purposes of subsection (1)\" and its H is \"the individual's income for the year\", so the reading taken is that inc is income determined as if no amount were deductible under paragraph 20(1)(ww). The other reading (paragraph (a.2) confined to the references to income in s. 118(1) itself) would leave inc as ordinary income; the two differ only for an individual with a 20(1)(ww) deduction." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_1, and_assoc]

end rule_ITA_118_1_1

namespace rule_ITA_118_1_A

abbrev CaseFacts := Findings (Taxpayer)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_A.cond.any (evalCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual computing the tax payable under Part I for a taxation year" = true ∧
    x.premise "the individual, at any time in the year, is a married person or a person in a common-law partnership who supports the individual's spouse or common-law partner" = true ∧
    x.premise "the individual is not living separate and apart from the spouse or common-law partner by reason of a breakdown of their marriage or common-law partnership" = true ∧
    x.premise "(i) the basic personal amount of the individual for the year (input bpa) and (ii) C + C.01 - C.1 with C.01 the basic personal amount" = true ∧
    x.premise "C.1 (input spouseInc) is the spouse's or partner's income for the year or, if living separate and apart at the end of the year because of a breakdown, that income while married or in the partnership and not so separated" = true ∧
    x.premise "C, $2,150 where the spouse or partner is dependent by reason of mental or physical infirmity, is taken as nil: the infirm-dependant supplement is held by claim #60" = true ∧
    x.premise "A is the appropriate percentage for the year, taken at 14% (s. 248(1) with s. 117(2)(a))" = true ∧
    x.invoked "Spouse or common-law partner amount: in computing tax payable under Part I, an individual who at any time in the year is married or in a common-law partnership, supports the spouse or common-law partner and is not living separate and apart by reason of a breakdown, may deduct A x B of s. 118(1) where B includes the total of (i) the basic personal amount and (ii) C + C.01 - C.1, with C.01 the basic personal amount and C.1 the spouse or common-law partner's income for the year (or, if separated at year end by a breakdown, that income while married or in the partnership and not so separated). The typed formula is the credit on that B: the appropriate percentage (14%) times bpa + (bpa - spouseInc), where bpa carries the value of ITA-118-1.1 and spouseInc carries the amount determined by the description of C.1. The term C ($2,150 when the spouse or partner is dependent by reason of infirmity) is the infirm-dependant supplement held by claim #60 (ita-seniors-families) and is taken as nil here. Under ITA s. 257 (negative formula amounts deemed nil), the algebraic formula C + C.01 - C.1 in subparagraph (ii) is floored at zero before adding the individual's own basic personal amount. Income for the year under s. 118(4)(a.2) (no s. 20(1)(ww) deduction) and the limits of s. 118(4)(a), (a.1) and (c) and s. 118(5) are held by claim #60 and not encoded. Married person, common-law partnership and support are not encoded (s. 248(1) and s. 252 outside this slice)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_A, and_assoc]

end rule_ITA_118_1_A

namespace rule_ITA_118_1_B

abbrev CaseFacts := Findings (Taxpayer)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_B.cond.any (evalCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual computing the tax payable under Part I for a taxation year" = true ∧
    x.premise "the individual does not claim a deduction for the year because of paragraph 118(1)(a)" = true ∧
    x.premise "at any time in the year the individual is (A) unmarried and not in a common-law partnership, or (B) married or in a common-law partnership, neither supported nor lived with the spouse or common-law partner, and is not supported by that spouse or common-law partner" = true ∧
    x.premise "the individual, alone or jointly, maintains a self-contained domestic establishment in which the individual lives and actually supports in it a person who is (A) resident in Canada (unless a child of the individual), (B) wholly dependent for support on the individual (or the individual and the others), (C) related to the individual, and (D) under 18 or dependent by reason of infirmity (unless a parent or grandparent)" = true ∧
    x.premise "(iii) the basic personal amount of the individual for the year (input bpa) and (iv) D + D.01 - D.1 with D.01 the basic personal amount and D.1 (input depInc) the dependent person's income for the year" = true ∧
    x.premise "D, $2,150 in the infirmity cases of (iv)(A), is taken as nil: the infirm-dependant supplement is held by claim #60" = true ∧
    x.premise "A is the appropriate percentage for the year, taken at 14% (s. 248(1) with s. 117(2)(a))" = true ∧
    x.defeats "118(1)(a)" = false ∧
    x.invoked "Wholly dependent person: an individual who does not claim a deduction because of paragraph 118(1)(a) and who, at any time in the year, (i) is unmarried and not in a common-law partnership, or is married or in a common-law partnership but neither supported nor lived with the spouse or partner and is not supported by them, and (ii) alone or jointly maintains a self-contained domestic establishment in which the individual lives and actually supports a person who is (A) resident in Canada (unless a child of the individual), (B) wholly dependent for support on the individual, (C) related to the individual, and (D) under 18 or so dependent by reason of infirmity (unless a parent or grandparent), may deduct A x B of s. 118(1) where B includes the total of (iii) the basic personal amount and (iv) D + D.01 - D.1, with D.01 the basic personal amount and D.1 the dependent person's income for the year. The typed formula is the credit on that B: 14% times bpa + (bpa - depInc), where depInc carries D.1. The term D ($2,150 in the two infirmity cases) is the infirm-dependant supplement held by claim #60 and is taken as nil. Under ITA s. 257 (negative formula amounts deemed nil), the algebraic formula D + D.01 - D.1 in subparagraph (iv) is floored at zero before adding the individual's own basic personal amount. s. 118(4)(a), (a.1), (b) and (c) and s. 118(5) limit who may claim and are held by claim #60; residence (s. 250), relation (s. 251), self-contained domestic establishment and support are not encoded." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_B, and_assoc]

end rule_ITA_118_1_B

namespace rule_ITA_118_2

abbrev CaseFacts := Findings (Taxpayer)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2.cond.any (evalCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual who, before the end of the year, has attained the age of 65 years" = true ∧
    x.premise "the individual has attained the age of 65 years before the end of the year" = true ∧
    x.premise "A is the appropriate percentage for the year, taken at 14%" = true ∧
    x.premise "ageInc is the individual's income for the year computed with no amount included for a gain from a disposition of property to which section 79 applies and no amount deductible under paragraph 20(1)(ww)" = true ∧
    x.premise "B is 15% of the amount, if any, by which ageInc exceeds $25,921" = true ∧
    x.premise "the dollar amounts are specified amounts indexed by s. 117.1(2)(h) (ITA-117.1-1), not applied in the typed formula" = true ∧
    x.invoked "Age credit: in computing tax payable under Part I for a year, an individual who has attained 65 before the end of the year may deduct A x ($6,408 - B), where A is the appropriate percentage (14%) and B is 15% of the amount, if any, by which the individual's income for the year would exceed $25,921 if no amount were included in respect of a gain from a disposition of property to which s. 79 applies and no amount were deductible under paragraph 20(1)(ww). The typed formula takes that adjusted income as the input ageInc (income for the year, not taxable income) and the printed amounts without indexation (s. 117.1(2)(h), see ITA-117.1-1). Under ITA s. 257 (negative formula amounts deemed nil), the algebraic formula A x ($6,408 - B) is floored at zero where B reaches or exceeds $6,408 (income at or above $68,641)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2, and_assoc]

end rule_ITA_118_2

namespace rule_ITA_118_10

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_10 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual computing the tax payable under Part I for a taxation year" = true ∧
    x.premise "A is the appropriate percentage for the taxation year, taken at 14%" = true ∧
    x.premise "empInc is the total of all amounts included in computing the individual's income for the year from an office or employment, or included in the taxpayer's income because of subparagraph 56(1)(r)(v)" = true ∧
    x.premise "the $1,000 is a specified amount indexed by s. 117.1(2)(i) (ITA-117.1-1), not applied in the typed formula" = true ∧
    x.invoked "Canada employment credit: in computing tax payable under Part I, an individual may deduct A x B, where A is the appropriate percentage (14%) and B is the lesser of $1,000 and the total of all amounts included in computing the individual's income for the year from an office or employment or included in the taxpayer's income because of subparagraph 56(1)(r)(v). The typed formula takes that total as the input empInc and the printed $1,000 (indexed by s. 117.1(2)(i))." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_10, and_assoc]

end rule_ITA_118_10

namespace rule_ITA_118_11

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_11 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual computing the tax payable under Part I for a taxation year after 2025 and before 2031" = true ∧
    x.premise "the taxation year is after 2024 and before 2031, and is not 2025 (2025 is ITA-118-11-2025)" = true ∧
    x.premise "credTotal is E: the total of the amounts deducted for the year under subsections 118(1), (2), (3) and (10) and sections 118.01, 118.041, 118.05, 118.06, 118.07, 118.2, 118.3, 118.5, 118.61, 118.62, 118.7, 118.8 and 118.9" = true ∧
    x.premise "F is the lesser of the amount deducted under section 118.1 for the year (input donCredit) and $200 multiplied by the appropriate percentage for the year" = true ∧
    x.premise "B is the appropriate percentage for the year (14%) and C is the first dollar amount for the year referred to in paragraph 117(2)(b) ($57,375)" = true ∧
    x.premise "D is 7.14% in any year other than 2025" = true ∧
    x.invoked "Top-up tax credit: in computing tax payable under Part I for a taxation year that is after 2024 and before 2031, an individual may deduct (A - B x C) x D, where A = E + F, E is the total of the amounts deducted for the year under s. 118(1), (2), (3) and (10) and under ss. 118.01, 118.041, 118.05, 118.06, 118.07, 118.2, 118.3, 118.5, 118.61, 118.62, 118.7, 118.8 and 118.9, F is the lesser of the amount deducted under s. 118.1 and $200 x the appropriate percentage, B is the appropriate percentage (14%), C is the first dollar amount referred to in paragraph 117(2)(b) ($57,375, the lower limit of that band) and D is 3.45% if the year is 2025 and 7.14% in any other case. This rule is the case of any year other than 2025 (D = 7.14%, that is 2026 to 2030); ITA-118-11-2025 is the 2025 case. The typed formula takes E as the input credTotal and the s. 118.1 deduction as donCredit; the credits that make up E and the s. 118.1 credit are computed by other rules, several held by claim #60 (118(3), 118.01, 118.041, 118.7, 118.8, 118.9) or outside this slice (118.1 to 118.62). Under ITA s. 257 (negative formula amounts deemed nil), the algebraic formula (A - B x C) x D is floored at zero when A is at or below B x C ($8,032.50). C is a specified amount under s. 117.1(2)(d) (ITA-117.1-2), indexed with s. 117(2). The $200 and the percentages are not specified amounts of s. 117.1(2). The credits making up E are computed by ITA-118-1-A, ITA-118-1-B, ITA-118-1-C, ITA-118-2, ITA-118-10, ITA-118.05-3, ITA-118.06-2, ITA-118.07-2, ITA-118.2-1, ITA-118.3-1, ITA-118.3-1-U18, ITA-118.5-1-A to D, ITA-118.61-2 and ITA-118.62, and the s. 118.1 credit by ITA-118.1-3; these are permission rules, and defLinks resolve to definition rules only, so they are named here and not linked." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_11, and_assoc]

end rule_ITA_118_11

namespace rule_ITA_118_11_2025

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_11_2025 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual computing the tax payable under Part I for the 2025 taxation year" = true ∧
    x.premise "the taxation year is 2025" = true ∧
    x.premise "credTotal, donCredit, B and C are as in ITA-118-11" = true ∧
    x.premise "D is 3.45% if the taxation year is 2025" = true ∧
    x.invoked "Top-up tax credit for the 2025 taxation year: the same formula as ITA-118-11 with D equal to 3.45%, the rate paragraph (a) of the description of D sets for 2025. All the limits stated in ITA-118-11 apply here too, including the ITA s. 257 nil floor on negative formula results, and that C is a specified amount indexed under s. 117.1(2)(d) (ITA-117.1-2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_11_2025, and_assoc]

end rule_ITA_118_11_2025

namespace rule_ITA_118_02_1_DNS

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_02_1_DNS x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the agreement entitles an individual to access content of the organization in digital form and that content is primarily written news" = true ∧
    x.premise "the organization does not hold a licence as defined in subsection 2(1) of the Broadcasting Act" = true ∧
    x.candidate "Digital news subscription: an agreement between an individual and a qualified Canadian journalism organization that (a) entitles the individual to access the organization's content in digital form that is primarily written news and (b) is with an organization that does not hold a licence as defined in subsection 2(1) of the Broadcasting Act. Qualified Canadian journalism organization (s. 248(1)) and the Broadcasting Act are not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_02_1_DNS, and_assoc]

end rule_ITA_118_02_1_DNS

namespace rule_ITA_118_02_1_QSE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_02_1_QSE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the amount is paid in the year for a digital news subscription" = true ∧
    x.premise "if the subscription also gives access to non-digital content or other content, the amount considered paid does not exceed (a) the cost of a comparable digital news subscription with the qualified Canadian journalism organization that solely provides access to content of qualified Canadian journalism organizations in digital form, or (b) if there is no such comparable digital news subscription, 1/2 of the amount actually paid" = true ∧
    x.candidate "Qualifying subscription expense, for a taxation year: the amount paid in the year for a digital news subscription, capped, where the subscription also gives access to non-digital content or to content other than that of qualified Canadian journalism organizations, at the cost of a comparable digital news subscription with the organization that solely provides access to content of qualified Canadian journalism organizations in digital form or, if there is no such comparable subscription, at half the amount actually paid. The typed inputs of the credit take the resulting total as subExp; the cap's two branches are not typed because the choice between them is a condition, not an arithmetic expression." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_02_1_QSE, and_assoc]

end rule_ITA_118_02_1_QSE

namespace rule_ITA_118_02_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_02_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual computing the tax payable under Part I for a taxation year before 2025" = true ∧
    x.premise "the taxation year is before 2025" = true ∧
    x.premise "A is the appropriate percentage for the year (input ap)" = true ∧
    x.premise "subExp is the total of all amounts each of which is a qualifying subscription expense of the individual for the year" = true ∧
    x.invoked "Digital news subscription tax credit: for a taxation year before 2025, an individual may deduct A x B where A is the appropriate percentage for the year and B is the lesser of $500 and the total of the individual's qualifying subscription expenses for the year. The credit does not exist for 2025 or later. The appropriate percentage for the years before 2025 is not in the consolidated s. 117(2) (whose marginal note is \"Rates for taxation years after 2024\", and whose text gives no rate keyed to an earlier year), so the typed formula takes it as the input ap and the total expenses as subExp. The $500 is not a specified amount of s. 117.1(2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_02_2, and_assoc]

end rule_ITA_118_02_2

namespace rule_ITA_118_02_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_02_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "individuals entitled to a deduction under section 118.02 for the same qualifying subscription expense" = true ∧
    x.premise "more than one individual is entitled to a deduction under this section for a taxation year in respect of a qualifying subscription expense" = true ∧
    x.premise "if the individuals cannot agree on the portion each can deduct, the Minister may fix the portions" = true ∧
    x.performed "Apportionment of credit: if more than one individual is entitled to a deduction under s. 118.02 for a year for the same qualifying subscription expense, the total of all amounts deductible shall not exceed the maximum that any one of them could deduct if alone, and where they cannot agree on the portions the Minister may fix them. The portions are not typed: the spec has no aggregation over a set of claimants." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_02_3, and_assoc]

end rule_ITA_118_02_3

namespace rule_ITA_118_02_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_02_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister and an individual with a digital news subscription" = true ∧
    x.premise "amounts paid under an agreement cease to be qualifying subscription expenses at a particular time in a calendar year" = true ∧
    x.premise "at that time the Minister has communicated or made available under paragraph 241(3.4)(b) that the amounts qualify" = true ∧
    x.premise "the deeming lasts until the end of the calendar year in which the Minister communicates that the amounts no longer qualify" = true ∧
    x.candidate "Ceasing to qualify: if amounts paid under an agreement cease to be qualifying subscription expenses at a time in a calendar year and the Minister had communicated under paragraph 241(3.4)(b) that they qualify, the amounts paid under the agreement are deemed to be qualifying subscription expenses, to the same extent as before, until the end of the calendar year in which the Minister communicates that they no longer qualify. The provision's own words say \"for the purposes of subsection (1)\"; the deeming is encoded as an edge on this rule (118.02(4), where the words occur) whose subject matter is the qualifying subscription expenses of subsection 118.02(1) (the definition ITA-118.02-1-QSE, linked), and the rule is itself a definition-kind deeming rule (docs/rule-shape.md: deeming rules are ordinary rules, usually kind definition, whose overrides carry the deeming edges; nothing here preserves a right or power from another rule). Paragraph 241(3.4)(b) is not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_02_4, and_assoc]

end rule_ITA_118_02_4

namespace rule_ITA_118_02_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_02_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an organization that enters into a digital news subscription agreement with an individual" = true ∧
    x.premise "the organization entered into a digital news subscription agreement with an individual" = true ∧
    x.premise "amounts paid under the agreement cease to be qualifying subscription expenses" = true ∧
    x.performed "Notice to individuals: if amounts paid under the agreement cease to be qualifying subscription expenses, the organization shall inform the individual of that." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_02_5, and_assoc]

end rule_ITA_118_02_5

namespace rule_ITA_118_04_1_DWELL

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_04_1_DWELL x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the housing unit is located in Canada" = true ∧
    x.premise "the housing unit includes its subjacent and immediately contiguous land, but not the portion of that land that exceeds the greater of 1/2 hectare and the portion that the individual establishes is necessary for the use and enjoyment of the housing unit as a residence" = true ∧
    x.premise "at that time (the time the term is read at) the individual (or a trust under which the individual is a beneficiary) owns, whether jointly with another person or otherwise, the unit, or a share of the capital stock of a co-operative housing corporation acquired for the sole purpose of acquiring the right to inhabit the housing unit owned by the corporation" = true ∧
    x.premise "the unit is ordinarily inhabited at any time during the eligible period by the individual, the individual's spouse, common-law partner, former spouse or former common-law partner, or a child of the individual" = true ∧
    x.candidate "Eligible dwelling of an individual, at any time: a housing unit in Canada (with its subjacent and contiguous land, not including the portion of that land that exceeds the greater of 1/2 hectare and the portion that the individual establishes is necessary for the use and enjoyment of the housing unit as a residence) that the individual, or a trust of which the individual is a beneficiary, owns at that time, whether jointly with another person or otherwise (or a co-operative housing share acquired solely to acquire the right to inhabit the unit) and that is ordinarily inhabited at any time in the eligible period by the individual, the individual's spouse, common-law partner or former spouse or partner, or a child of the individual." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_04_1_DWELL, and_assoc]

end rule_ITA_118_04_1_DWELL

namespace rule_ITA_118_04_1_PERIOD

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_04_1_PERIOD x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the period begins on January 28, 2009 and ends on January 31, 2010" = true ∧
    x.candidate "Eligible period: January 28, 2009 to January 31, 2010." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_04_1_PERIOD, and_assoc]

end rule_ITA_118_04_1_PERIOD

namespace rule_ITA_118_04_1_INDIV

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_04_1_INDIV x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "individual does not include a trust" = true ∧
    x.candidate "For this section, individual does not include a trust." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_04_1_INDIV, and_assoc]

end rule_ITA_118_04_1_INDIV

namespace rule_ITA_118_04_1_QEXP

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_04_1_QEXP x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the outlay or expense is made or incurred by the individual or a qualifying relation during the eligible period" = true ∧
    x.premise "it is directly attributable to a qualifying renovation by the individual and is the cost of goods acquired or services received during the eligible period" = true ∧
    x.premise "it does not fall within paragraphs (a) to (i) of the definition: used goods, an agreement entered into before the eligible period, property usable independently of the renovation, annual or routine repair or maintenance, a household appliance, an electronic home-entertainment device, financing costs, an outlay for gaining or producing income from a business or property, or goods or services of a non-arm's-length person not registered for Part IX of the Excise Tax Act" = true ∧
    x.candidate "Qualifying expenditure of an individual: an outlay or expense made or incurred by the individual or a qualifying relation during the eligible period, directly attributable to a qualifying renovation and for goods acquired or services received in the period, including permits and equipment rental, but excluding the nine kinds in paragraphs (a) to (i) (used goods, pre-period agreements, independently usable property, routine repair, appliances, electronic home-entertainment devices, financing costs, income-producing outlays, and non-arm's-length supplies from an unregistered person). The exclusions are conditions, not arithmetic; the typed credit takes the total as renoExp." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_04_1_QEXP, and_assoc]

end rule_ITA_118_04_1_QEXP

namespace rule_ITA_118_04_1_QREL

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_04_1_QREL x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the person is the individual's spouse or common-law partner, or a child of the individual not 18 before the end of 2009" = true ∧
    x.premise "a child who was at any time in the eligible period married, in a common-law partnership or a parent is excluded" = true ∧
    x.candidate "Qualifying relation in respect of an individual: the individual's spouse or common-law partner, or a child of the individual who has not attained 18 before the end of 2009 (other than a child who was, in the eligible period, married, in a common-law partnership or a parent)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_04_1_QREL, and_assoc]

end rule_ITA_118_04_1_QREL

namespace rule_ITA_118_04_1_QREN

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_04_1_QREN x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the property is at that time an eligible dwelling of the individual or of a qualifying relation" = true ∧
    x.premise "the renovation is of an enduring nature and integral to the eligible dwelling" = true ∧
    x.candidate "Qualifying renovation by an individual, at any time: a renovation or alteration of a property that is then an eligible dwelling of the individual or of a qualifying relation, that is of an enduring nature and that is integral to the eligible dwelling." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_04_1_QREN, and_assoc]

end rule_ITA_118_04_1_QREN

namespace rule_ITA_118_04_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_04_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a) the entity is a co-operative housing corporation, condominium corporation (or syndicate of co-owners) or similar entity, the outlay is in respect of a property that is owned, administered or managed by that corporation, and the property includes an eligible dwelling of the individual" = true ∧
    x.premise "(b) the entity is a trust and the outlay is in respect of a property owned by the trust that includes an eligible dwelling of the individual" = true ∧
    x.premise "the outlay would be a qualifying expenditure of the entity if it were a natural person and the property were its eligible dwelling" = true ∧
    x.premise "the entity has notified the individual, in writing, of the individual's share" = true ∧
    x.premise "the amount included is the individual's share of the outlay (for a trust, the share reasonably attributable to the individual, having regard to the outlays made or incurred in respect of the eligible dwelling of the individual, including common areas relevant to more than one eligible dwelling)" = true ∧
    x.candidate "Rules of application: a qualifying expenditure of an individual includes the individual's share of an outlay of a co-operative housing corporation, condominium corporation or similar entity, or of a trust, in respect of property that includes the individual's eligible dwelling, if the outlay would be a qualifying expenditure of the entity were it a natural person and the entity has notified the individual in writing of the share. For a trust the share is that reasonably attributable to the individual." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_04_2, and_assoc]

end rule_ITA_118_04_2

namespace rule_ITA_118_04_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_04_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual computing the tax payable under Part I for the 2009 taxation year" = true ∧
    x.premise "the taxation year is the individual's 2009 taxation year" = true ∧
    x.premise "A is the appropriate percentage for the year (input ap)" = true ∧
    x.premise "renoExp is the total of all amounts each of which is a qualifying expenditure of the individual" = true ∧
    x.premise "the individual is not a trust" = true ∧
    x.invoked "Home renovation tax credit: for the individual's 2009 taxation year, A x (B - $1,000), where A is the appropriate percentage for the year and B is the lesser of $10,000 and the total of the individual's qualifying expenditures. The appropriate percentage for 2009 is not in the consolidated s. 117(2), so it is the input ap; the total is renoExp. Under ITA s. 257 (negative formula amounts deemed nil), the algebraic formula A x (B - $1,000) is floored at zero where renoExp is at or below $1,000. Spent: the eligible period ended January 31, 2010." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_04_3, and_assoc]

end rule_ITA_118_04_3

namespace rule_ITA_118_04_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_04_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual who claims under both s. 118.04 and s. 118.2" = true ∧
    x.premise "the amounts otherwise qualify to be included for the purposes of both provisions" = true ∧
    x.invoked "Interaction with the medical expense credit: despite paragraph 248(28)(b), an amount may be included in determining both the s. 118.04(3) amount and the s. 118.2 amount if each otherwise qualifies. Paragraph 248(28)(b) is outside this slice and not encoded; the s. 118.2 amount is encoded in the ITA-118.2-1 and ITA-118.2-2 rules of this block, which this rule only permits to be counted alongside the s. 118.04(3) amount." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_04_4, and_assoc]

end rule_ITA_118_04_4

namespace rule_ITA_118_04_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_04_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "individuals entitled to a deduction under section 118.04 for the same qualifying expenditure" = true ∧
    x.premise "more than one individual is entitled to a deduction under this section in respect of a qualifying expenditure of an individual" = true ∧
    x.premise "if the individuals cannot agree, the Minister may fix the portions" = true ∧
    x.performed "Apportionment of credit: where more than one individual is entitled to a deduction under s. 118.04 for a qualifying expenditure of an individual, the total deductible shall not exceed what any one could deduct if alone, and the Minister may fix the portions if they cannot agree. Not typed (no aggregation over claimants)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_04_5, and_assoc]

end rule_ITA_118_04_5

namespace rule_ITA_118_05_1_HOME

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_05_1_HOME x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the home is a qualifying home as defined in subsection 146.01(1) (not encoded) acquired after January 27, 2009" = true ∧
    x.premise "(a) acquired, whether jointly or otherwise, by the individual or the individual's spouse or common-law partner, and the individual intends to inhabit it as a principal place of residence not later than one year after its acquisition" = true ∧
    x.premise "(a)(ii) the individual did not own, whether jointly or otherwise, a home that was occupied by the individual in the period that began at the beginning of the fourth preceding calendar year that ended before the acquisition and ended on the day before the acquisition" = true ∧
    x.premise "(a)(iii) the individual's spouse or common-law partner did not, in that period, own, whether jointly or otherwise, (A) a home that was inhabited by the individual during the marriage or common-law partnership, or (B) a share of the capital stock of a cooperative housing corporation that relates to a housing unit inhabited by the individual during the marriage or common-law partnership" = true ∧
    x.premise "(b) or acquired by the individual for the benefit of a specified person, the individual intends that the specified person inhabit it as a principal place of residence not later than one year after its acquisition, and the purpose of the acquisition is to enable the specified person to live in (A) a home that is more accessible by the specified person or in which the specified person is more mobile or functional, or (B) an environment better suited to the specified person's personal needs and care" = true ∧
    x.candidate "Qualifying home in respect of an individual: a qualifying home as defined in subsection 146.01(1) acquired after January 27, 2009 where (a) the individual or the spouse or partner acquires it, intends the individual to inhabit it as a principal residence within a year, and did not own, whether jointly or otherwise, a home occupied by the individual in the period from the beginning of the fourth preceding calendar year ending before the acquisition to the day before the acquisition (with a like test for a home of the spouse or partner that the individual inhabited during the marriage or partnership, or a co-operative housing share relating to such a unit), or (b) the individual acquires it for a specified person to live in a more accessible or better suited home. The definition of qualifying home in s. 146.01(1) is in the same Act (I-3.3) but outside this block and not encoded in this rule." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_05_1_HOME, and_assoc]

end rule_ITA_118_05_1_HOME

namespace rule_ITA_118_05_1_SPEC

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_05_1_SPEC x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the person is the individual or is related to the individual at that time" = true ∧
    x.premise "the person would be entitled to a deduction under subsection 118.3(1) for the taxation year that includes that time if it were read without reference to paragraph (c)" = true ∧
    x.candidate "Specified person in respect of an individual, at any time: a person who is the individual or related to the individual at that time and who would be entitled to a deduction under s. 118.3(1) for the person's taxation year that includes that time if that subsection were read without its paragraph (c). Section 118.3(1) is encoded in this block (ITA-118.3-1 and ITA-118.3-1-U18), but those are permission rules and defLinks resolve to definition rules only, so they are named here and not linked." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_05_1_SPEC, and_assoc]

end rule_ITA_118_05_1_SPEC

namespace rule_ITA_118_05_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_05_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the individual's interest (or right) in the home is registered in accordance with the land registration system or similar system where it is located" = true ∧
    x.candidate "Rules of application: an individual is considered to have acquired a qualifying home only if the individual's interest in it is registered under the land registration system or similar system where it is located." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_05_2, and_assoc]

end rule_ITA_118_05_2

namespace rule_ITA_118_05_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_05_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual in a taxation year in which a qualifying home in respect of the individual is acquired" = true ∧
    x.premise "the taxation year is one in which a qualifying home in respect of the individual is acquired" = true ∧
    x.premise "the appropriate percentage for the year is taken at 14%" = true ∧
    x.invoked "First-time homebuyers' tax credit: in the year a qualifying home is acquired, an individual may deduct $10,000 multiplied by the appropriate percentage (14%), which is $1,400. The $10,000 is not a specified amount of s. 117.1(2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_05_3, and_assoc]

end rule_ITA_118_05_3

namespace rule_ITA_118_05_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_05_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "individuals entitled to a deduction under section 118.05 for the same qualifying home" = true ∧
    x.premise "more than one individual is entitled to a deduction under this section in respect of a particular qualifying home" = true ∧
    x.premise "if the individuals cannot agree, the Minister may fix the portions" = true ∧
    x.performed "Apportionment of credit: where more than one individual is entitled to a deduction under s. 118.05 for the same qualifying home, the total deductible shall not exceed what any one could deduct if alone, and the Minister may fix the portions if they cannot agree. Not typed (no aggregation over claimants)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_05_4, and_assoc]

end rule_ITA_118_05_4

namespace rule_ITA_118_06_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_06_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the services consist primarily of responding to and being on call for firefighting and related emergency calls, attending meetings of the fire department and participating in required training related to the prevention or suppression of fires" = true ∧
    x.premise "services to a particular fire department are excluded if the individual provides firefighting services to it otherwise than as a volunteer" = true ∧
    x.candidate "Eligible volunteer firefighting services, for s. 118.06 and s. 118.07: services provided by an individual as a volunteer firefighter to a fire department that consist primarily of responding to and being on call for firefighting and related emergency calls, attending the department's meetings and participating in required training on preventing or suppressing fires, but not services to a department to which the individual also provides firefighting services otherwise than as a volunteer. The French version excludes only \"les services de lutte contre les incendies fournis ... autrement qu'à titre de volontaire\", which reads narrower than the English; the encoding follows the English and the divergence is recorded for the second reading (a volunteer who also serves the same department in a paid capacity)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_06_1, and_assoc]

end rule_ITA_118_06_1

namespace rule_ITA_118_06_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_06_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual who performs eligible volunteer firefighting services in the year" = true ∧
    x.premise "the individual performs eligible volunteer firefighting services in the year" = true ∧
    x.premise "the individual performs in the year not less than 200 hours of service, each an hour of eligible volunteer firefighting service for a fire department or of eligible search and rescue volunteer service for an eligible search and rescue organization" = true ∧
    x.premise "the individual provides the certificates referred to in subsections 118.06(3) and 118.07(3) as and when requested by the Minister" = true ∧
    x.premise "the appropriate percentage for the year is taken at 14%" = true ∧
    x.invoked "Volunteer firefighter tax credit: an individual who performs eligible volunteer firefighting services in the year may deduct $6,000 multiplied by the appropriate percentage (14%), which is $840, if the individual (a) performs at least 200 hours of service in the year, each an hour of eligible volunteer firefighting service for a fire department or of eligible search and rescue volunteer service (s. 118.07) for an eligible search and rescue organization, and (b) provides the certificates of s. 118.06(3) (ITA-118.06-3) and s. 118.07(3) (ITA-118.07-3) when the Minister requests; those are duty rules and defLinks resolve to definition rules only, so they are named here and not linked. The hours test and certificates are conditions; the typed formula is the amount once they hold. The $6,000 is not a specified amount of s. 117.1(2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_06_2, and_assoc]

end rule_ITA_118_06_2

namespace rule_ITA_118_06_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_06_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual making a claim under section 118.06 when the Minister demands" = true ∧
    x.premise "the Minister demands a certificate" = true ∧
    x.premise "the certificate is written, from the fire chief or a delegated official of each fire department to which the individual provided eligible volunteer firefighting services for the year" = true ∧
    x.premise "it attests to the number of hours of eligible volunteer firefighting services performed in the year for the particular department" = true ∧
    x.performed "Certificate: if the Minister so demands, an individual claiming under s. 118.06 shall provide a written certificate from the fire chief or a delegated official of each fire department served, attesting to the hours of eligible volunteer firefighting services performed in the year for that department." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_06_3, and_assoc]

end rule_ITA_118_06_3

namespace rule_ITA_118_07_1_ORG

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_07_1_ORG x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the organization is a member of the Search and Rescue Volunteer Association of Canada, the Civil Air Search and Rescue Association or the Canadian Coast Guard Auxiliary" = true ∧
    x.premise "or its status as a search and rescue organization is recognized by a provincial, municipal or public authority" = true ∧
    x.candidate "Eligible search and rescue organization: a search and rescue organization that (a) is a member of the Search and Rescue Volunteer Association of Canada, the Civil Air Search and Rescue Association or the Canadian Coast Guard Auxiliary, or (b) whose status as a search and rescue organization is recognized by a provincial, municipal or public authority." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_07_1_ORG, and_assoc]

end rule_ITA_118_07_1_ORG

namespace rule_ITA_118_07_1_SERV

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_07_1_SERV x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the services consist primarily of responding to and being on call for search and rescue and related emergency calls, attending meetings of the organization and participating in required training related to search and rescue services" = true ∧
    x.premise "services to an organization are excluded if the individual provides search and rescue services to it otherwise than as a volunteer" = true ∧
    x.candidate "Eligible search and rescue volunteer services: services, other than eligible volunteer firefighting services, provided by an individual as a volunteer to an eligible search and rescue organization that consist primarily of responding to and being on call for search and rescue and related emergency calls, attending the organization's meetings and participating in required training, but not services to an organization to which the individual also provides search and rescue services otherwise than as a volunteer." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_07_1_SERV, and_assoc]

end rule_ITA_118_07_1_SERV

namespace rule_ITA_118_07_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_07_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual who performs eligible search and rescue volunteer services in the year" = true ∧
    x.premise "the individual performs eligible search and rescue volunteer services in the year" = true ∧
    x.premise "the individual performs in the year not less than 200 hours of service, each an hour of eligible search and rescue volunteer service for an eligible search and rescue organization or of eligible volunteer firefighting services for a fire department" = true ∧
    x.premise "the individual provides the certificates referred to in subsections 118.07(3) and 118.06(3) as and when requested by the Minister" = true ∧
    x.premise "the individual has not deducted an amount under section 118.06 for the year" = true ∧
    x.premise "the appropriate percentage for the year is taken at 14%" = true ∧
    x.defeats "118.06(2)" = false ∧
    x.invoked "Search and rescue volunteer tax credit: an individual who performs eligible search and rescue volunteer services in the year may deduct $6,000 multiplied by the appropriate percentage (14%), which is $840, if the individual (a) performs at least 200 hours of eligible search and rescue volunteer service or eligible volunteer firefighting service, (b) provides the certificates of s. 118.07(3) and s. 118.06(3) when requested, and (c) has not deducted an amount under s. 118.06 for the year. Paragraph (c) bars this credit once s. 118.06 has been deducted for the year; s. 118.06(2) has no matching bar, so the text closes only that one order, and the two credits are not stated to be alternatives in the other order. The hours may be pooled across the two kinds of service. The $6,000 is not a specified amount of s. 117.1(2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_07_2, and_assoc]

end rule_ITA_118_07_2

namespace rule_ITA_118_07_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_07_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual making a claim under section 118.07 when the Minister demands" = true ∧
    x.premise "the Minister demands a certificate" = true ∧
    x.premise "the certificate is written, from the team president or other individual who fulfils a similar role of each eligible search and rescue organization to which the individual provided eligible search and rescue volunteer services for the year" = true ∧
    x.premise "it attests to the number of hours performed in the year for the particular organization" = true ∧
    x.performed "Certificate: if the Minister so demands, an individual claiming under s. 118.07 shall provide a written certificate from the team president (or the individual in a similar role) of each eligible search and rescue organization served, attesting to the hours of eligible search and rescue volunteer services performed in the year for that organization." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_07_3, and_assoc]

end rule_ITA_118_07_3

namespace rule_ITA_118_2_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual computing the tax payable under Part I for a taxation year" = true ∧
    x.premise "A is the appropriate percentage for the year, taken at 14% (s. 248(1) with s. 117(2)(a))" = true ∧
    x.premise "B (input medExp) is the total of the individual's medical expenses (ITA-118.2-1-B)" = true ∧
    x.premise "C is the lesser of $1,813 and 3% of the individual's income for the taxation year (input inc)" = true ∧
    x.premise "D (input medDep) is the total over dependants of the individual, other than a child under 18 at year end, of E - F (ITA-118.2-1-D, ITA-118.2-1-F)" = true ∧
    x.premise "dependant has the meaning assigned by s. 118(6): a named cross-block gap, held by claim #60, not encoded" = true ∧
    x.premise "the $1,813 is a specified amount indexed by s. 117.1(2)(k) (ITA-117.1-1), not applied in the typed formula" = true ∧
    x.invoked "Medical expense credit: in computing tax payable under Part I, an individual may deduct A x [(B - C) + D], where A is the appropriate percentage (14%), B is the total of the individual's medical expenses (ITA-118.2-1-B), C is the lesser of $1,813 and 3% of the individual's income for the year, and D is the total, over the individual's dependants other than a child under 18 at year end, of E - F (ITA-118.2-1-D). The typed formula takes B as the input medExp, the individual's income for the year as inc (income for the year, not taxable income) and D as medDep. The printed $1,813 is carried unindexed, as for the other dollar amounts of this block: s. 117.1(2)(k) indexes it (ITA-117.1-1, with priorAmt and cpiFactor as inputs), and the typed credit evaluates at the printed amount. Under ITA s. 257 (negative formula amounts deemed nil), the algebraic formula A x [(B - C) + D] is floored at zero when (B - C) + D is negative. No rounding is stated. B and D are sums over a variable set of expenses and dependants, which Expr cannot aggregate, so they are inputs. Named cross-block gaps: dependant within the meaning of s. 118(6), held by claim #60 (ita-seniors-families); s. 64 and s. 122.51(2), referred to in B(b) and (c), are outside this block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2_1, and_assoc]

end rule_ITA_118_2_1

namespace rule_ITA_118_2_1_B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2_1_B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the expenses are in respect of the individual, the spouse or common-law partner or a child of the individual not 18 before the end of the year" = true ∧
    x.premise "(a) they are evidenced by receipts filed with the Minister" = true ∧
    x.premise "(b) they were not included in determining an amount under subsection 118.2(1), section 64 or subsection 122.51(2) for a preceding taxation year" = true ∧
    x.premise "(c) they are not included in determining such an amount by any other taxpayer for any taxation year" = true ∧
    x.premise "(d) they were paid by the individual or the individual's legal representative within any period of 12 months that ends in the year or, for a person who died in the year, any period of 24 months that includes the day of death" = true ∧
    x.candidate "B, the individual's medical expenses: the total of the individual's medical expenses in respect of the individual, the individual's spouse or common-law partner or a child of the individual who has not attained 18 before the end of the year, that (a) are evidenced by receipts filed with the Minister, (b) were not included in determining an amount under s. 118.2(1), s. 64 or s. 122.51(2) for a preceding year, (c) are not included by any other taxpayer for any year, and (d) were paid by the individual or the individual's legal representative within any 12-month period ending in the year (24 months including the day of death where the expenses were for a person who died in the year). The total is a sum over a variable set of expenses, so it is the input medExp and not typed as an expression. The 12-month window is a rule on a choice among periods and is not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2_1_B, and_assoc]

end rule_ITA_118_2_1_B

namespace rule_ITA_118_2_1_D

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2_1_D x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "each amount is in respect of a dependant of the individual within the meaning assigned by subsection 118(6) (not encoded, claim #60)" = true ∧
    x.premise "a child of the individual who has not attained 18 before the end of the year is excluded" = true ∧
    x.premise "the amount for each dependant is E - F (ITA-118.2-1-F)" = true ∧
    x.candidate "D, the dependants' excess: the total of all amounts each of which is, for a dependant of the individual (within s. 118(6), a named cross-block gap held by claim #60), other than a child of the individual not 18 before the end of the year, the amount E - F (ITA-118.2-1-F). The total is a sum over a variable set of dependants, which Expr cannot aggregate, so it is the input medDep in the credit; the per-dependant amount E - F is typed in ITA-118.2-1-F. Under ITA s. 257 (negative formula amounts deemed nil), each dependant's algebraic formula E - F (ITA-118.2-1-F) is floored at zero." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2_1_D, and_assoc]

end rule_ITA_118_2_1_D

namespace rule_ITA_118_2_1_F

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2_1_F x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "E (input depMedExp) is the individual's medical expenses in respect of the dependant that are evidenced by receipts filed with the Minister, were not included in an earlier year, are not included by any other taxpayer, and were paid within the period referred to in paragraph (d) of the description of B" = true ∧
    x.premise "F is the lesser of $1,813 and 3% of the dependant's income for the year (input depMedInc)" = true ∧
    x.premise "the $1,813 is a specified amount indexed by s. 117.1(2)(k) (ITA-117.1-1), not applied in the typed formula" = true ∧
    x.candidate "E - F for one dependant: E is the individual's medical expenses in respect of the dependant that (a) are evidenced by receipts filed with the Minister, (b) were not included in determining an amount under s. 118.2(1) or s. 122.51(2) in respect of the individual for a preceding year, (c) are not included by any other taxpayer for any year, and (d) were paid by the individual or the individual's legal representative within the period of paragraph (d) of B; F is the lesser of $1,813 and 3% of the dependant's income for the year. The typed formula takes E as depMedExp and the dependant's income as depMedInc (a different input from depInc of s. 118(1)(b)), and carries the printed $1,813 unindexed (s. 117.1(2)(k))." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2_1_F, and_assoc]

end rule_ITA_118_2_1_F

namespace rule_ITA_118_2_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the amount is paid in a case described in one of paragraphs 118.2(2)(a) to (v) (ITA-118.2-2-A and its siblings)" = true ∧
    x.premise "the patient is the individual, the spouse or common-law partner or a dependant of the individual within the meaning of subsection 118(6) (not encoded, claim #60)" = true ∧
    x.premise "subsections 118.2(2.1) to (4) cut back, add to or deem amounts in this definition" = true ∧
    x.candidate "Medical expenses: for s. 118.2(1), a medical expense of an individual is an amount paid in a case listed in paragraphs (a) to (v) of s. 118.2(2), each encoded as its own definition rule (the ITA-118.2-2- rules). The lead-in itself is not typed; the amounts fixed in some paragraphs (the $10,000 and $20,000 of (b.1), the $2,000 of (l.5), the $5,000 and 20% of (l.7)) are typed in those paragraphs, are not dollar amounts of s. 118.2(1) and so are not indexed under s. 117.1(2)(k). Named cross-block gap: dependant within the meaning of s. 118(6), held by claim #60." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2_2, and_assoc]

end rule_ITA_118_2_2

namespace rule_ITA_118_2_2_A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2_2_A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the amount is paid to a medical practitioner, dentist or nurse or a public or licensed private hospital" = true ∧
    x.premise "it is for medical or dental services provided to the patient in the year the expense was incurred" = true ∧
    x.premise "the patient is the individual, the spouse or common-law partner or a dependant (s. 118(6), not encoded, claim #60)" = true ∧
    x.candidate "Services: an amount paid to a medical practitioner, dentist or nurse or a public or licensed private hospital for medical or dental services provided to the patient (the individual, the spouse or common-law partner, or a dependant within the meaning of s. 118(6), a named cross-block gap held by claim #60) in the taxation year in which the expense was incurred. Who is a medical practitioner, dentist or nurse is set by s. 118.4(2) (ITA-118.4-2); the lists are not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2_2_A, and_assoc]

end rule_ITA_118_2_2_A

namespace rule_ITA_118_2_2_B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2_2_B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the amount is remuneration for one full-time attendant on, or for the full-time care in a nursing home of, the patient" = true ∧
    x.premise "an amount would, but for paragraph 118.3(1)(c), be deductible under section 118.3 in computing a taxpayer's tax payable for the year the expense was incurred" = true ∧
    x.premise "the attendant is not the individual's spouse or common-law partner and is not under 18 when the remuneration is paid" = true ∧
    x.candidate "Full-time attendant or nursing home: remuneration for one full-time attendant on, or for full-time care in a nursing home of, a patient for whom an amount would, but for s. 118.3(1)(c), be deductible under s. 118.3 (the disability amount), the attendant not being the individual's spouse or common-law partner or under 18 at the time of payment." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2_2_B, and_assoc]

end rule_ITA_118_2_2_B

namespace rule_ITA_118_2_2_B1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2_2_B1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the remuneration is for attendant care provided in Canada to the patient" = true ∧
    x.premise "the patient is a person in respect of whom an amount may be deducted under section 118.3 for the year the expense was incurred" = true ∧
    x.premise "no part of the remuneration is included in a deduction claimed in respect of the patient under section 63 or 64 or paragraph (b), (b.2), (c), (d) or (e) for any taxation year" = true ∧
    x.premise "when paid the attendant is neither the individual's spouse or common-law partner nor under 18" = true ∧
    x.premise "each receipt filed with the Minister was issued by the payee and, where the payee is an individual, contains that individual's Social Insurance Number" = true ∧
    x.premise "the individual does not die in the year (the $10,000 case)" = true ∧
    x.candidate "Attendant care in Canada: remuneration for attendant care provided in Canada to a patient who may be the subject of a s. 118.3 amount, not also claimed under ss. 63, 64 or paragraphs (b), (b.2), (c), (d) or (e), the attendant being neither the individual's spouse or common-law partner nor under 18, and each receipt being issued by the payee with a Social Insurance Number where the payee is an individual, to the extent the total paid does not exceed $10,000. ITA-118.2-2-B1-DEATH is the $20,000 case. The typed formula is the cap, with the amount paid as the input attCare." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2_2_B1, and_assoc]

end rule_ITA_118_2_2_B1

namespace rule_ITA_118_2_2_B1_DEATH

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2_2_B1_DEATH x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "all the conditions of ITA-118.2-2-B1 hold" = true ∧
    x.premise "the individual dies in the year, so the cap is $20,000" = true ∧
    x.candidate "Attendant care in Canada, individual dies in the year: the same as ITA-118.2-2-B1 with the cap $20,000. The statute's words are 'or $20,000 if the individual dies in the year'." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2_2_B1_DEATH, and_assoc]

end rule_ITA_118_2_2_B1_DEATH

namespace rule_ITA_118_2_2_B2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2_2_B2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the group home is in Canada and is maintained and operated exclusively for the benefit of individuals who have a severe and prolonged impairment" = true ∧
    x.premise "because of the impairment an amount may be deducted under section 118.3 in respect of the patient for the taxation year in which the expense is incurred" = true ∧
    x.premise "no part of the remuneration is included in a deduction under section 63 or 64 or paragraph (b), (b.1), (c), (d) or (e) for any taxation year" = true ∧
    x.premise "each receipt was issued by the payee and, where the payee is an individual, contains that individual's Social Insurance Number" = true ∧
    x.candidate "Group home: remuneration for the patient's care or supervision in a group home in Canada maintained and operated exclusively for individuals who have a severe and prolonged impairment, where the patient may be the subject of a s. 118.3 amount because of the impairment, no part is claimed under ss. 63, 64 or paragraphs (b), (b.1), (c), (d) or (e), and each receipt is issued by the payee with a Social Insurance Number where the payee is an individual." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2_2_B2, and_assoc]

end rule_ITA_118_2_2_B2

namespace rule_ITA_118_2_2_C

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2_2_C x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the patient lives in a self-contained domestic establishment and the remuneration is for one full-time attendant on the patient" = true ∧
    x.premise "a medical practitioner has certified in writing that, by reason of mental or physical infirmity, the patient is and is likely to be for a long-continued period of indefinite duration dependent on others for personal needs and care and so requires a full-time attendant" = true ∧
    x.premise "the attendant is neither the individual's spouse or common-law partner nor under 18 when the remuneration is paid" = true ∧
    x.premise "each receipt was issued by the payee and, where the payee is an individual, contains that individual's Social Insurance Number" = true ∧
    x.candidate "Attendant in the patient's home: remuneration for one full-time attendant on the patient in a self-contained domestic establishment in which the patient lives, if the patient is, and has been certified in writing by a medical practitioner to be, dependent on others for personal needs and care by reason of mental or physical infirmity likely to be of long-continued indefinite duration and so requires a full-time attendant, the attendant is neither the spouse or common-law partner nor under 18, and each receipt is issued by the payee with a Social Insurance Number where the payee is an individual." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2_2_C, and_assoc]

end rule_ITA_118_2_2_C

namespace rule_ITA_118_2_2_D

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2_2_D x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the amount is for the full-time care of the patient in a nursing home" = true ∧
    x.premise "a medical practitioner has certified in writing that, by reason of lack of normal mental capacity, the patient is and in the foreseeable future will continue to be dependent on others for personal needs and care" = true ∧
    x.candidate "Nursing home: an amount for the full-time care in a nursing home of a patient who has been certified in writing by a medical practitioner to be dependent on others for personal needs and care, now and in the foreseeable future, by reason of lack of normal mental capacity." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2_2_D, and_assoc]

end rule_ITA_118_2_2_D

namespace rule_ITA_118_2_2_E

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2_2_E x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the amount is for the care, or the care and training, of the patient at a school, institution or other place" = true ∧
    x.premise "an appropriately qualified person has certified in writing that, by reason of a physical or mental handicap, the patient requires the equipment, facilities or personnel specially provided there for individuals suffering from the same handicap" = true ∧
    x.candidate "Special school: an amount for the care, or care and training, at a school, institution or other place of a patient who has been certified in writing by an appropriately qualified person to require, by reason of a physical or mental handicap, the equipment, facilities or personnel specially provided there. Who is an appropriately qualified person is not defined and not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2_2_E, and_assoc]

end rule_ITA_118_2_2_E

namespace rule_ITA_118_2_2_F

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2_2_F x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the amount is for transportation by ambulance to or from a public or licensed private hospital for the patient" = true ∧
    x.candidate "Ambulance: an amount for transportation by ambulance to or from a public or licensed private hospital for the patient." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2_2_F, and_assoc]

end rule_ITA_118_2_2_F

namespace rule_ITA_118_2_2_G

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2_2_G x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the payment is to a person engaged in the business of providing transportation services" = true ∧
    x.premise "it is for the transportation of the patient and one individual who accompanied the patient" = true ∧
    x.premise "the patient was, and has been certified in writing by a medical practitioner to be, incapable of travelling without the assistance of an attendant" = true ∧
    x.premise "the trip is between the locality where the patient dwells and a place not less than 40 kilometres from it where medical services are normally provided" = true ∧
    x.premise "(iii) substantially equivalent medical services are not available in the locality, (iv) the route is reasonably direct, and (v) the patient travels to obtain medical services for himself or herself and it is reasonable to do so" = true ∧
    x.candidate "Transportation of a patient over 40 km: an amount paid to a person in the business of providing transportation services, to the extent paid for transporting the patient and one accompanying individual, where the patient was and has been certified in writing by a medical practitioner to be incapable of travelling without an attendant, between the locality where the patient dwells and a place not less than 40 kilometres away where medical services are normally provided, provided substantially equivalent services are not available locally, the route is reasonably direct and the trip is for the patient's own medical services and is reasonable. Section 118.2(4) deems an amount paid where a business transporter is not readily available (ITA-118.2-4)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2_2_G, and_assoc]

end rule_ITA_118_2_2_G

namespace rule_ITA_118_2_2_H

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2_2_H x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the expenses are reasonable travel expenses other than those described in paragraph (g)" = true ∧
    x.premise "they are for the patient and, where the patient has been certified in writing by a medical practitioner to be incapable of travelling without an attendant, one accompanying individual" = true ∧
    x.premise "the place is not less than 80 km from the locality where the patient dwells" = true ∧
    x.premise "the circumstances in subparagraphs (g)(iii) to (v) apply" = true ∧
    x.candidate "Travel expenses over 80 km: reasonable travel expenses (other than those in paragraph (g)) incurred in respect of the patient and, where the patient was and has been certified in writing by a medical practitioner to be incapable of travelling without an attendant, one accompanying individual, to obtain medical services in a place not less than 80 km from the locality where the patient dwells, if the circumstances of subparagraphs (g)(iii) to (v) apply." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2_2_H, and_assoc]

end rule_ITA_118_2_2_H

namespace rule_ITA_118_2_2_I

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2_2_I x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the amount is for, or in respect of, one of the listed devices for the patient" = true ∧
    x.candidate "Devices on the statutory list: an amount for, or in respect of, an artificial limb, an iron lung, a rocking bed for poliomyelitis victims, a wheel chair, crutches, a spinal brace, a brace for a limb, an ileostomy or colostomy pad, a truss for hernia, an artificial eye, a laryngeal speaking aid, an aid to hearing, an artificial kidney machine, phototherapy equipment for the treatment of psoriasis or other skin disorders, or an oxygen concentrator, for the patient." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2_2_I, and_assoc]

end rule_ITA_118_2_2_I

namespace rule_ITA_118_2_2_I1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2_2_I1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the amount is for products required by the patient by reason of incontinence caused by illness, injury or affliction" = true ∧
    x.candidate "Incontinence products: an amount for or in respect of diapers, disposable briefs, catheters, catheter trays, tubing or other products required by the patient by reason of incontinence caused by illness, injury or affliction." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2_2_I1, and_assoc]

end rule_ITA_118_2_2_I1

namespace rule_ITA_118_2_2_J

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2_2_J x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the device treats or corrects a defect of vision of the patient" = true ∧
    x.premise "it is prescribed by a medical practitioner or optometrist" = true ∧
    x.candidate "Vision: an amount for eye glasses or other devices for the treatment or correction of a defect of vision of the patient, as prescribed by a medical practitioner or optometrist." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2_2_J, and_assoc]

end rule_ITA_118_2_2_J

namespace rule_ITA_118_2_2_K

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2_2_K x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the amount is for the listed equipment or substance for use by the patient" = true ∧
    x.premise "it is prescribed by a medical practitioner" = true ∧
    x.candidate "Oxygen and insulin: an amount for an oxygen tent or other equipment necessary to administer oxygen, or for insulin, oxygen, liver extract injectible for pernicious anaemia or vitamin B12 for pernicious anaemia, for the patient's use as prescribed by a medical practitioner." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2_2_K, and_assoc]

end rule_ITA_118_2_2_K

namespace rule_ITA_118_2_2_L

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2_2_L x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the patient is blind or profoundly deaf or has severe autism, severe diabetes, severe epilepsy, severe mental impairment or a severe and prolonged impairment that markedly restricts the use of the arms or legs" = true ∧
    x.premise "the amount is for (i) an animal that is (A) specially trained to (I) in the case of severe mental impairment, perform specific tasks (excluding, for greater certainty, the provision of emotional support) that assist the patient in coping with the impairment (English followed; the French (I) names only the individual, \"le particulier\"), and (II) in all other cases, assist the patient in coping with the impairment, and (B) provided by a person or organization one of whose main purposes is such training of animals, (ii) the care and maintenance of such an animal, including food and veterinary care, (iii) the reasonable travel expenses of the patient incurred for the purpose of attending a school, institution or other facility that trains, in the handling of such animals, individuals who are so impaired, or (iv) the reasonable board and lodging expenses of the patient incurred for the purpose of the patient's full-time attendance at a facility referred to in (iii)" = true ∧
    x.candidate "Service animals and related costs, on behalf of a patient who is blind or profoundly deaf or has severe autism, severe diabetes, severe epilepsy, severe mental impairment or a severe and prolonged impairment that markedly restricts the use of the arms or legs: (i) an animal specially trained to assist the patient and provided by a person or organization whose main purposes include such training (for severe mental impairment, to perform specific tasks, excluding emotional support), (ii) its care and maintenance including food and veterinary care, (iii) the patient's reasonable travel expenses to attend a school or facility that trains such individuals in handling the animals, and (iv) reasonable board and lodging for full-time attendance there. The French (I) names only the individual (\"le particulier\") as the person the animal assists in coping, where the English names the patient and the French (II) names the individual, spouse or common-law partner or dependant; the English text is followed. The parenthetical \"excluding, for greater certainty, the provision of emotional support\" is carried as a forGreaterCertainty edge on the specific tasks of (i)(A)(I) (the French reads only \"(excluant le soutien affectif)\", with no words for greater certainty; English followed)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2_2_L, and_assoc]

end rule_ITA_118_2_2_L

namespace rule_ITA_118_2_2_L1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2_2_L1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the patient requires a bone marrow or organ transplant" = true ∧
    x.premise "the amount is for reasonable expenses (other than expenses described in the travel, board and lodging limb), including legal fees and insurance premiums, to locate a compatible donor and arrange the transplant, or for reasonable travel, board and lodging of the donor and the patient (and one accompanying person each) in respect of the transplant, other than expenses in paragraphs (g) and (h)" = true ∧
    x.candidate "Transplants: on behalf of a patient who requires a bone marrow or organ transplant, (i) reasonable expenses (other than expenses described in subparagraph (ii)), including legal fees and insurance premiums, to locate a compatible donor and arrange the transplant, and (ii) reasonable travel, board and lodging of the donor and the patient, each with one accompanying person, other than expenses in paragraphs (g) and (h)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2_2_L1, and_assoc]

end rule_ITA_118_2_2_L1

namespace rule_ITA_118_2_2_L2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2_2_L2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the patient lacks normal physical development or has a severe and prolonged mobility impairment" = true ∧
    x.premise "the expenses are reasonable and enable the patient to gain access to, or be mobile or functional within, the dwelling" = true ∧
    x.premise "they are not of a type that would typically be expected to increase the value of the dwelling" = true ∧
    x.premise "they are of a type that would not normally be incurred by persons with normal physical development or without a severe and prolonged mobility impairment" = true ∧
    x.candidate "Renovations: reasonable expenses for renovations or alterations to a dwelling of a patient who lacks normal physical development or has a severe and prolonged mobility impairment, to give access to, or mobility or function within, the dwelling, if they are not of a type that would typically increase the value of the dwelling and are of a type not normally incurred by persons without that condition." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2_2_L2, and_assoc]

end rule_ITA_118_2_2_L2

namespace rule_ITA_118_2_2_L21

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2_2_L21 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the patient lacks normal physical development or has a severe and prolonged mobility impairment" = true ∧
    x.premise "the expenses are reasonable incremental costs of construction that enable the patient to gain access to, or be mobile or functional within, the principal place of residence" = true ∧
    x.premise "they are not of a type that would typically be expected to increase the value of the dwelling and are of a type that would not normally be incurred by persons without that condition" = true ∧
    x.candidate "Construction: reasonable expenses for the construction of the patient's principal place of residence that can reasonably be considered incremental costs incurred to enable the patient, who lacks normal physical development or has a severe and prolonged mobility impairment, to gain access to, or be mobile or functional within, the residence, on the same two conditions as paragraph (l.2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2_2_L21, and_assoc]

end rule_ITA_118_2_2_L21

namespace rule_ITA_118_2_2_L3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2_2_L3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the expenses are reasonable and relate to rehabilitative therapy, including training in lip reading and sign language" = true ∧
    x.premise "they are incurred to adjust for the patient's hearing or speech loss" = true ∧
    x.candidate "Hearing or speech therapy: reasonable expenses for rehabilitative therapy, including training in lip reading and sign language, incurred to adjust for the patient's hearing or speech loss." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2_2_L3, and_assoc]

end rule_ITA_118_2_2_L3

namespace rule_ITA_118_2_2_L4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2_2_L4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the patient has a speech or hearing impairment" = true ∧
    x.premise "the payment is to a person in the business of providing such services" = true ∧
    x.candidate "Interpretation and captioning: on behalf of a patient with a speech or hearing impairment, sign language interpretation or real-time captioning services, to the extent paid to a person in the business of providing them." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2_2_L4, and_assoc]

end rule_ITA_118_2_2_L4

namespace rule_ITA_118_2_2_L41

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2_2_L41 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the patient has a mental or physical impairment" = true ∧
    x.premise "a medical practitioner has certified in writing that the patient, because of the impairment, requires such services" = true ∧
    x.premise "the payment is made to a person in the business of providing such services" = true ∧
    x.candidate "Note-taking: on behalf of a patient with a mental or physical impairment, note-taking services, if a medical practitioner has certified in writing that the patient requires them because of the impairment and the payee is in the business of providing them." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2_2_L41, and_assoc]

end rule_ITA_118_2_2_L41

namespace rule_ITA_118_2_2_L42

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2_2_L42 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the patient has a physical impairment" = true ∧
    x.premise "a medical practitioner has certified in writing that the patient, because of the impairment, requires the software" = true ∧
    x.candidate "Voice recognition software: on behalf of a patient with a physical impairment, the cost of voice recognition software, if a medical practitioner has certified in writing that the patient requires it because of the impairment." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2_2_L42, and_assoc]

end rule_ITA_118_2_2_L42

namespace rule_ITA_118_2_2_L43

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2_2_L43 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the patient is blind or has a severe learning disability" = true ∧
    x.premise "a medical practitioner has certified in writing that the patient, because of the impairment, requires such services" = true ∧
    x.premise "the payment is made to a person in the business of providing such services" = true ∧
    x.candidate "Reading services: on behalf of a patient who is blind or has a severe learning disability, reading services, if a medical practitioner has certified in writing that the patient requires them because of the impairment and the payee is in the business of providing them." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2_2_L43, and_assoc]

end rule_ITA_118_2_2_L43

namespace rule_ITA_118_2_2_L44

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2_2_L44 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the patient is blind and profoundly deaf" = true ∧
    x.premise "the payment is made to a person in the business of providing those services" = true ∧
    x.candidate "Deaf-blind intervening: on behalf of a patient who is blind and profoundly deaf, deaf-blind intervening services, if the payment is to a person in the business of providing them." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2_2_L44, and_assoc]

end rule_ITA_118_2_2_L44

namespace rule_ITA_118_2_2_L5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2_2_L5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the patient lacks normal physical development or has a severe and prolonged mobility impairment" = true ∧
    x.premise "the expenses are reasonable moving expenses within the meaning of subsection 62(3) and none is deducted under section 62 for any taxation year" = true ∧
    x.premise "the move is to a dwelling more accessible by the patient or in which the patient is more mobile or functional" = true ∧
    x.premise "the total of the expenses claimed under this paragraph by all persons in respect of the move does not exceed $2,000 (a condition on the total claimed; the typed formula is the most that can be claimed)" = true ∧
    x.candidate "Moving expenses: reasonable moving expenses (within s. 62(3), not including any expense deducted under s. 62) of a patient who lacks normal physical development or has a severe and prolonged mobility impairment, for a move to a dwelling more accessible to the patient or in which the patient is more mobile or functional, if the total claimed under this paragraph by all persons for the move does not exceed $2,000. The limit is worded as a condition on the total claimed under this paragraph by all persons for the move, not as an extent limit; because the claimant chooses what is claimed, the typed formula takes the most that can be claimed, lesser($2,000, movingExp), with the expenses as the input movingExp. The other reading, that a claim above $2,000 yields nothing under the paragraph at all, is not adopted (the French \"déduites\" and the English \"claimed\" both speak of the amount actually claimed or deducted and neither says \"to the extent\"). The $2,000 is not in s. 118.2(1) and is not indexed. The all-persons total is an aggregation over a set of claimants and is not typed." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2_2_L5, and_assoc]

end rule_ITA_118_2_2_L5

namespace rule_ITA_118_2_2_L6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2_2_L6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the patient has a severe and prolonged mobility impairment" = true ∧
    x.premise "the expenses are reasonable and relate to alterations to the driveway of the patient's principal place of residence to facilitate access to a bus" = true ∧
    x.candidate "Driveway: reasonable expenses for alterations to the driveway of the principal place of residence of a patient who has a severe and prolonged mobility impairment, to facilitate the patient's access to a bus." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2_2_L6, and_assoc]

end rule_ITA_118_2_2_L6

namespace rule_ITA_118_2_2_L7

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2_2_L7 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the van has been adapted, at acquisition or within 6 months after, for the transportation of a patient who requires the use of a wheelchair" = true ∧
    x.premise "the amount is limited to the lesser of $5,000 and 20% of the excess of the amount paid for the van over the portion included because of paragraph (m)" = true ∧
    x.candidate "Wheelchair van: for a van that, at its acquisition or within 6 months after, has been adapted for transporting a patient who requires a wheelchair, the lesser of $5,000 and 20% of the amount by which (i) the amount paid for the van exceeds (ii) the portion of that amount included because of paragraph (m) in the individual's deduction under s. 118.2 for any year. The typed formula takes (i) as vanCost and (ii) as vanM. The $5,000 is not in s. 118.2(1) and is not indexed." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2_2_L7, and_assoc]

end rule_ITA_118_2_2_L7

namespace rule_ITA_118_2_2_L8

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2_2_L8 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the expenses are reasonable and are not paid to a person who was then the individual's spouse or common-law partner or under 18" = true ∧
    x.premise "the training relates to the mental or physical infirmity of a person who is related to the individual" = true ∧
    x.premise "that person is a member of the individual's household or is dependent on the individual for support" = true ∧
    x.candidate "Caregiver training: reasonable expenses (other than amounts paid to the individual's spouse or common-law partner or a person under 18) to train the individual, or a person related to the individual, if the training relates to the mental or physical infirmity of a person who is related to the individual and is a member of the individual's household or dependent on the individual for support." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2_2_L8, and_assoc]

end rule_ITA_118_2_2_L8

namespace rule_ITA_118_2_2_L9

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2_2_L9 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the therapy is provided because of the patient's severe and prolonged impairment" = true ∧
    x.premise "because of the impairment an amount may be deducted under section 118.3 for the year the remuneration is paid" = true ∧
    x.premise "the therapy is prescribed by, and administered under the general supervision of, a medical doctor, a nurse practitioner or a psychologist (mental impairment) or a medical doctor, a nurse practitioner or an occupational therapist (physical impairment)" = true ∧
    x.premise "at payment the payee is neither the individual's spouse or common-law partner nor under 18" = true ∧
    x.premise "each receipt was issued by the payee and, where the payee is an individual, contains that individual's Social Insurance Number" = true ∧
    x.candidate "Therapy: remuneration for therapy provided to the patient because of a severe and prolonged impairment, if an amount may be deducted under s. 118.3 for the year because of the impairment, the therapy is prescribed by and administered under the general supervision of (A) a medical doctor, nurse practitioner or psychologist, for mental impairment, or (B) a medical doctor, nurse practitioner or occupational therapist, for physical impairment, the payee is neither the individual's spouse or common-law partner nor under 18, and each receipt is issued by the payee with a Social Insurance Number where the payee is an individual. The two practitioner lists are conditions, not encoded as sets." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2_2_L9, and_assoc]

end rule_ITA_118_2_2_L9

namespace rule_ITA_118_2_2_L91

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2_2_L91 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the patient has a learning disability or a mental impairment" = true ∧
    x.premise "a medical practitioner has certified in writing that the patient, because of it, requires the services" = true ∧
    x.premise "the services are supplementary to the primary education of the patient" = true ∧
    x.premise "the payee is ordinarily engaged in the business of providing such services to individuals who are not related to the payee" = true ∧
    x.candidate "Tutoring: remuneration for tutoring services rendered to, and supplementary to the primary education of, a patient who has a learning disability or a mental impairment and has been certified in writing by a medical practitioner to require them, if paid to a person ordinarily engaged in the business of providing such services to individuals not related to the payee." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2_2_L91, and_assoc]

end rule_ITA_118_2_2_L91

namespace rule_ITA_118_2_2_L92

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2_2_L92 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "an amount would be deductible under section 118.3 for the year, if the Act were read without reference to paragraph 118.3(1)(c)" = true ∧
    x.premise "the plan is required to access public funding for specialized therapy or is prescribed by a medical doctor, a nurse practitioner or a psychologist (mental impairment) or a medical doctor, a nurse practitioner or an occupational therapist (physical impairment)" = true ∧
    x.premise "the therapy in the plan is prescribed by, and if undertaken administered under the general supervision of, a practitioner of those kinds" = true ∧
    x.premise "the payee is ordinarily engaged in a business that includes the design of such plans for individuals who are not related to the payee" = true ∧
    x.candidate "Therapy plan: remuneration for designing an individualized therapy plan for a patient because of a severe and prolonged impairment, if an amount would, reading the Act without paragraph 118.3(1)(c), be deductible under s. 118.3, the plan is required to access public funding for specialized therapy or is prescribed by the practitioners listed for (l.9), the therapy in it is prescribed and supervised by them, and the payee is ordinarily engaged in a business that includes designing such plans for individuals not related to the payee." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2_2_L92, and_assoc]

end rule_ITA_118_2_2_L92

namespace rule_ITA_118_2_2_M

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2_2_M x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the device or equipment is of a prescribed kind (regulation, not encoded)" = true ∧
    x.premise "it is prescribed by a medical practitioner" = true ∧
    x.premise "it is not described in any other paragraph of subsection 118.2(2)" = true ∧
    x.premise "it meets prescribed conditions as to its use or the reason for its acquisition (not encoded)" = true ∧
    x.premise "the amount is limited to the amount, if any, prescribed in respect of the device (not encoded)" = true ∧
    x.candidate "Prescribed devices: an amount for a device or equipment for use by the patient that is of a prescribed kind, is prescribed by a medical practitioner, is not described in another paragraph of s. 118.2(2) and meets prescribed conditions, to the extent the amount paid does not exceed the amount, if any, prescribed for it. The kinds, conditions and amounts are in regulations outside the consolidated text of this Act and are not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2_2_M, and_assoc]

end rule_ITA_118_2_2_M

namespace rule_ITA_118_2_2_N

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2_2_N x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the substance is not one described in paragraph (k), and is manufactured, sold or represented for use in diagnosis, treatment or prevention of a disease, disorder or abnormal physical state, or in restoring, correcting or modifying an organic function" = true ∧
    x.premise "it can lawfully be acquired for use by the patient only if prescribed by a medical practitioner or dentist, and its purchase is recorded by a pharmacist" = true ∧
    x.premise "or it is prescribed by regulation (not encoded)" = true ∧
    x.candidate "Drugs: an amount for (i) drugs, medicaments or other preparations or substances (other than those in paragraph (k)) that are manufactured, sold or represented for use in the diagnosis, treatment or prevention of a disease, disorder or abnormal physical state or its symptoms, or in restoring, correcting or modifying an organic function, that can lawfully be acquired for the patient only if prescribed by a medical practitioner or dentist, and whose purchase is recorded by a pharmacist, or (ii) those prescribed by regulation (not encoded)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2_2_N, and_assoc]

end rule_ITA_118_2_2_N

namespace rule_ITA_118_2_2_O

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2_2_O x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the procedures or services are for maintaining health, preventing disease or assisting in the diagnosis or treatment of an injury, illness or disability" = true ∧
    x.premise "they are for the patient as prescribed by a medical practitioner or dentist" = true ∧
    x.candidate "Diagnostic procedures: an amount for laboratory, radiological or other diagnostic procedures or services, with necessary interpretations, for maintaining health, preventing disease or assisting in the diagnosis or treatment of an injury, illness or disability, for the patient as prescribed by a medical practitioner or dentist." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2_2_O, and_assoc]

end rule_ITA_118_2_2_O

namespace rule_ITA_118_2_2_P

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2_2_P x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the payee is authorized under the laws of a province to carry on the business of a dental mechanic" = true ∧
    x.premise "the payment is for making or repairing an upper or lower denture, or for the taking of impressions, bite registrations and insertions for one, for the patient" = true ∧
    x.candidate "Dentures: an amount to a person authorized under provincial law to carry on the business of a dental mechanic, for making or repairing an upper or lower denture, or for taking impressions, bite registrations and insertions in respect of making one, for the patient." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2_2_P, and_assoc]

end rule_ITA_118_2_2_P

namespace rule_ITA_118_2_2_Q

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2_2_Q x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the amount is a premium, contribution or other consideration under a private health services plan" = true ∧
    x.premise "the plan is in respect of one or more of the individual, the spouse or common-law partner and a household member connected by blood, marriage, common-law partnership or adoption" = true ∧
    x.premise "it is not deducted under subsection 20.01(1) in computing an individual's income from a business for any taxation year, to that extent" = true ∧
    x.candidate "Private health services plan: a premium, contribution or other consideration under a private health services plan in respect of one or more of the individual, the spouse or common-law partner and a member of the individual's household connected by blood, marriage, common-law partnership or adoption, except to the extent deducted under s. 20.01(1) in computing business income for any year." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2_2_Q, and_assoc]

end rule_ITA_118_2_2_Q

namespace rule_ITA_118_2_2_R

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2_2_R x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the patient has celiac disease" = true ∧
    x.premise "the amount is the incremental cost of acquiring gluten-free food products as compared to comparable non-gluten-free products" = true ∧
    x.premise "a medical practitioner has certified in writing that the patient, because of the disease, requires a gluten-free diet" = true ∧
    x.candidate "Celiac disease: on behalf of a patient who has celiac disease, the incremental cost of gluten-free food products compared with comparable non-gluten-free products, if a medical practitioner has certified in writing that the patient requires a gluten-free diet because of the disease. The incremental cost is a difference of two amounts of a variable set of purchases and is not typed." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2_2_R, and_assoc]

end rule_ITA_118_2_2_R

namespace rule_ITA_118_2_2_S

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2_2_S x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the drugs are obtained under Health Canada's Special Access Programme in accordance with sections C.08.010 and C.08.011 of the Food and Drug Regulations (not encoded)" = true ∧
    x.premise "they are purchased for use by the patient" = true ∧
    x.candidate "Special Access Programme drugs: an amount for drugs obtained under Health Canada's Special Access Programme in accordance with sections C.08.010 and C.08.011 of the Food and Drug Regulations and purchased for use by the patient." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2_2_S, and_assoc]

end rule_ITA_118_2_2_S

namespace rule_ITA_118_2_2_T

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2_2_T x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the devices are obtained under Health Canada's Special Access Programme in accordance with Part 2 of the Medical Devices Regulations (not encoded)" = true ∧
    x.premise "they are purchased for use by the patient" = true ∧
    x.candidate "Special Access Programme devices: an amount for medical devices obtained under Health Canada's Special Access Programme in accordance with Part 2 of the Medical Devices Regulations and purchased for use by the patient." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2_2_T, and_assoc]

end rule_ITA_118_2_2_T

namespace rule_ITA_118_2_2_U

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2_2_U x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the patient holds a medical document under the Cannabis Regulations (not encoded)" = true ∧
    x.premise "the amount is the cost of cannabis, cannabis oil, cannabis plant seeds or cannabis products purchased for medical purposes from a holder of a licence for sale (not encoded)" = true ∧
    x.candidate "Medical cannabis: on behalf of a patient who holds a medical document under the Cannabis Regulations to support medical use, the cost of cannabis, cannabis oil, cannabis plant seeds or cannabis products purchased for medical purposes from a holder of a licence for sale." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2_2_U, and_assoc]

end rule_ITA_118_2_2_U

namespace rule_ITA_118_2_2_V

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2_2_V x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the payee is a fertility clinic or donor bank in Canada" = true ∧
    x.premise "the amount is a fee or other amount paid or payable to obtain sperm, ova or embryos" = true ∧
    x.premise "it is to enable the conception of a child by the individual, the spouse or common-law partner or a surrogate mother on behalf of the individual" = true ∧
    x.candidate "Fertility: an amount paid to a fertility clinic, or donor bank, in Canada as a fee or other amount paid or payable to obtain sperm, ova or embryos to enable the conception of a child by the individual, the spouse or common-law partner or a surrogate mother on behalf of the individual." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2_2_V, and_assoc]

end rule_ITA_118_2_2_V

namespace rule_ITA_118_2_2_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2_2_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual claiming medical expenses" = true ∧
    x.premise "the services are provided purely for cosmetic purposes" = true ∧
    x.premise "they are not necessary for medical or reconstructive purposes" = true ∧
    x.premise "if both hold, the amounts and related expenses are not medical expenses" = true ∧
    x.defeats "118.2(2)" = false ∧
    x.candidate "Cosmetic purposes: the medical expenses of s. 118.2(2) do not include amounts paid for medical or dental services, or related expenses, provided purely for cosmetic purposes, unless necessary for medical or reconstructive purposes. Kind: definition (a scope provision that narrows what the medical expenses of s. 118.2(2) include), as the mirror rules 118.2(2.2) and (2.21) widen it; not an exemption (no charge or duty is lifted) and not a prohibition (the words are \"do not include\", not \"shall not be included\" as in s. 118.2(3)(b))." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2_2_1, and_assoc]

end rule_ITA_118_2_2_1

namespace rule_ITA_118_2_2_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2_2_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual claiming medical expenses" = true ∧
    x.premise "the amount is paid for the purpose of a patient (within s. 118.2(2)) conceiving a child" = true ∧
    x.premise "it would be a medical expense of the individual under s. 118.2(2) if the patient were incapable of conceiving a child because of a medical condition" = true ∧
    x.candidate "Fertility expenses: an amount is deemed to be a medical expense of the individual if it is paid for the purpose of a patient conceiving a child and would be a medical expense under s. 118.2(2) if the patient were incapable of conceiving because of a medical condition." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2_2_2, and_assoc]

end rule_ITA_118_2_2_2

namespace rule_ITA_118_2_2_21

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2_2_21 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual claiming medical expenses" = true ∧
    x.premise "(a) the amount is paid by the individual or the individual's spouse or common-law partner" = true ∧
    x.premise "(b) it is an expenditure described in sections 2 to 4 of the Reimbursement Related to Assisted Human Reproduction Regulations (not encoded), or is paid in respect of a surrogate mother or donor and would be such an expenditure if paid to that person" = true ∧
    x.premise "(c) it would be a medical expense under subsection 118.2(2) if paid in respect of a good or service provided to the individual or the spouse or common-law partner" = true ∧
    x.premise "(d) it is an expense incurred in Canada" = true ∧
    x.premise "(e) it is paid for the purpose of the individual becoming a parent" = true ∧
    x.candidate "Surrogacy expenses: an amount is deemed to be a medical expense of the individual if (a) paid by the individual or the spouse or common-law partner, (b) it is an expenditure under ss. 2 to 4 of the Reimbursement Related to Assisted Human Reproduction Regulations, or is paid in respect of a surrogate mother or donor and would be one if paid to that person, (c) it would be a medical expense under s. 118.2(2) if paid in respect of a good or service provided to the individual or the spouse or partner, (d) it is incurred in Canada, and (e) it is paid for the purpose of the individual becoming a parent. The Regulations are not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2_2_21, and_assoc]

end rule_ITA_118_2_2_21

namespace rule_ITA_118_2_3A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2_3A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual claiming medical expenses" = true ∧
    x.premise "the amount is included in computing the individual's income for a year from an office or employment" = true ∧
    x.premise "it is in respect of a medical expense described in subsection 118.2(2) paid or provided by an employer at a particular time" = true ∧
    x.candidate "Employer-provided medical expenses, for the purposes of subsection (1): an amount included in computing the individual's income from an office or employment in respect of a medical expense described in s. 118.2(2) paid or provided by an employer at a time is deemed to be a medical expense paid by the individual at that time." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2_3A, and_assoc]

end rule_ITA_118_2_3A

namespace rule_ITA_118_2_3B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2_3B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual claiming medical expenses" = true ∧
    x.premise "the individual, the patient (the person referred to in subsection 118.2(2)), a person related to either, or the legal representative of any of them is entitled to be reimbursed for the expense" = true ∧
    x.premise "the entitlement is carved out only to the extent that the amount of the reimbursement is required to be included in computing income and is not deductible in computing taxable income: where only part of the reimbursement is so included and not deductible, only that part is a medical expense" = true ∧
    x.premise "the rest of the entitlement is not a medical expense: the expense is not included to the extent of the entitlement" = true ∧
    x.defeats "118.2(2)" = false ∧
    x.performed "Reimbursable expenses, for the purposes of subsection (1): no expense is included as a medical expense to the extent that the individual, the patient, a person related to either, or the legal representative of any of them is entitled to be reimbursed for it, except to the extent the reimbursement is required to be included in computing income and is not deductible in computing taxable income. Not typed: the extent of entitlement is a per-expense amount over a variable set of expenses, and the exception turns on the treatment of the reimbursement elsewhere in the Act." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2_3B, and_assoc]

end rule_ITA_118_2_3B

namespace rule_ITA_118_2_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual who uses a vehicle for a medical trip" = true ∧
    x.premise "a person engaged in the business of providing transportation services is not readily available" = true ∧
    x.premise "the individual makes use of a vehicle for a purpose described in paragraph 118.2(2)(g)" = true ∧
    x.premise "the amount deemed paid is such amount as is reasonable in the circumstances" = true ∧
    x.candidate "Deemed payment for a vehicle: where a person in the business of providing transportation services is not readily available and an individual makes use of a vehicle for a purpose in paragraph (2)(g), the individual or the individual's legal representative is deemed to have paid to such a person, for operating the vehicle, an amount that is reasonable in the circumstances. The reasonable amount is not typed: the statute names no rate." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_2_4, and_assoc]

end rule_ITA_118_2_4

namespace rule_ITA_118_3_1_IMP

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_3_1_IMP x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the individual has one or more impairments in physical or mental functions that are severe and prolonged" = true ∧
    x.premise "prolonged is as defined in paragraph 118.4(1)(a)" = true ∧
    x.candidate "Severe and prolonged impairment, for s. 118.3(1)(a): the individual has one or more severe and prolonged impairments in physical or mental functions. 'Prolonged' is defined in s. 118.4(1)(a) (ITA-118.4-1-A); paragraph (a) does not use the marked-restriction terms, which belong to paragraphs (a.1) to (a.3). This is a condition on the individual and not an arithmetic expression, so it is not typed." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_3_1_IMP, and_assoc]

end rule_ITA_118_3_1_IMP

namespace rule_ITA_118_3_1_CERT

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_3_1_CERT x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a.2) for an impairment whose effects markedly restrict a single basic activity of daily living (or would but for therapy), a medical practitioner has certified in prescribed form that the impairment is severe and prolonged with those effects" = true ∧
    x.premise "the medical practitioner is a medical doctor, a nurse practitioner or, (i) for a sight impairment, an optometrist, (ii) for speech, a speech-language pathologist, (iii) for hearing, an audiologist, (iv) for feeding or dressing, an occupational therapist, (v) for walking, an occupational therapist or, after February 22, 2005, a physiotherapist, (vi) for mental functions necessary for everyday life, a psychologist" = true ∧
    x.premise "(a.3) for impairments that significantly restrict more than one basic activity with a cumulative effect equivalent to a marked restriction in a single one, a medical practitioner has certified in prescribed form that they are severe and prolonged with those effects" = true ∧
    x.premise "the practitioner there is, for feeding or dressing oneself or walking, a medical doctor, a nurse practitioner or an occupational therapist, and for any other impairment, a medical doctor or nurse practitioner" = true ∧
    x.premise "the persons named are as defined in subsection 118.4(2) (ITA-118.4-2)" = true ∧
    x.candidate "Practitioner certification, s. 118.3(1)(a.2) and (a.3): a medical practitioner has certified in prescribed form (a.2) that an impairment in physical or mental functions is severe and prolonged and its effects are such that the individual's ability to perform a basic activity of daily living is markedly restricted (or would be but for therapy), where the practitioner is a medical doctor, a nurse practitioner or, for (i) sight, an optometrist, (ii) speech, a speech-language pathologist, (iii) hearing, an audiologist, (iv) feeding or dressing, an occupational therapist, (v) walking, an occupational therapist or, after February 22, 2005, a physiotherapist, (vi) mental functions necessary for everyday life, a psychologist; or (a.3) that impairments limit more than one basic activity significantly with a cumulative effect equivalent to a marked restriction in one, where the practitioner is a medical doctor or nurse practitioner, or for feeding, dressing or walking, a medical doctor, a nurse practitioner or an occupational therapist. Not encoded: the practitioner lists, the prescribed form and the per-impairment choice of practitioner are sets and matches over a variable number of impairments, which the spec has no machinery for; they are conditions only. Who counts as a practitioner is set by s. 118.4(2) (ITA-118.4-2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_3_1_CERT, and_assoc]

end rule_ITA_118_3_1_CERT

namespace rule_ITA_118_3_1

abbrev CaseFacts := Findings (Taxpayer)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.NonRefundableCredits.rule_ITA_118_3_1.cond.any (evalCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_3_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual, aged 18 or over before the end of the year, with a severe and prolonged impairment" = true ∧
    x.premise "(a) the individual has one or more severe and prolonged impairments in physical or mental functions (ITA-118.3-1-IMP)" = true ∧
    x.premise "(a.1) the effects are such that the ability to perform more than one basic activity of daily living is significantly restricted with a cumulative effect equivalent to a marked restriction in one, or the ability to perform a basic activity of daily living is markedly restricted or would be but for therapy that is essential to sustain a vital function, is required at least two times each week for a total averaging not less than 14 hours a week, and cannot reasonably be expected to be of significant benefit to persons who are not so impaired" = true ∧
    x.premise "(a.2) or (a.3) a medical practitioner of the listed kinds has certified in prescribed form (ITA-118.3-1-CERT)" = true ∧
    x.premise "(b) the individual has filed the certificate described in paragraph (a.2) or (a.3) with the Minister for a taxation year" = true ∧
    x.premise "(c) no amount in respect of remuneration for an attendant or care in a nursing home, in respect of the individual, is included in calculating a deduction under section 118.2 (otherwise than because of paragraph 118.2(2)(b.1)) for the year by the individual or by any other person" = true ∧
    x.premise "A is the appropriate percentage for the year, taken at 14% (s. 248(1) with s. 117(2)(a))" = true ∧
    x.premise "B is $6,000, a specified amount indexed by s. 117.1(2)(l) (ITA-117.1-1), not applied in the typed formula" = true ∧
    x.premise "this rule is the case where the individual has attained the age of 18 years before the end of the year (paragraph (b) of the description of C: \"in any other case, zero\"), so C is zero; the case of an individual who has not attained 18 is ITA-118.3-1-U18" = true ∧
    x.defeats "118.2(2)(b.1)" = false ∧
    x.invoked "Disability tax credit, individual not under 18 before the end of the year: where the individual (a) has a severe and prolonged impairment, (a.1) whose effects meet the restriction tests, (a.2) or (a.3) certified by a listed practitioner, (b) has filed the certificate with the Minister for a taxation year, and (c) no amount for attendant or nursing-home remuneration is included in a s. 118.2 deduction for the year (other than under 118.2(2)(b.1)) by anyone, the individual may deduct A x (B + C), where A is the appropriate percentage (14%), B is $6,000 and C is nil in any case other than (a) (an individual under 18). The typed formula is A x $6,000, with the printed $6,000 carried unindexed (s. 117.1(2)(l)). The under-18 supplement is ITA-118.3-1-U18; the attendant-claim bar in (c) is a condition on claims by any person, not typed. The statute states no floor and this formula needs none." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_3_1, and_assoc]

end rule_ITA_118_3_1

namespace rule_ITA_118_3_1_U18

abbrev CaseFacts := Findings (Taxpayer)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.NonRefundableCredits.rule_ITA_118_3_1_U18.cond.any (evalCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_3_1_U18 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual under 18 before the end of the year, with a severe and prolonged impairment" = true ∧
    x.premise "(a) the individual has one or more severe and prolonged impairments in physical or mental functions (ITA-118.3-1-IMP)" = true ∧
    x.premise "(a.1) the effects are such that the ability to perform more than one basic activity of daily living is significantly restricted with a cumulative effect equivalent to a marked restriction in one, or the ability to perform a basic activity of daily living is markedly restricted or would be but for therapy that is essential to sustain a vital function, is required at least two times each week for a total averaging not less than 14 hours a week, and cannot reasonably be expected to be of significant benefit to persons who are not so impaired" = true ∧
    x.premise "(a.2) or (a.3) a medical practitioner of the listed kinds has certified in prescribed form (ITA-118.3-1-CERT)" = true ∧
    x.premise "(b) the individual has filed the certificate described in paragraph (a.2) or (a.3) with the Minister for a taxation year" = true ∧
    x.premise "(c) no amount in respect of remuneration for an attendant or care in a nursing home, in respect of the individual, is included in calculating a deduction under section 118.2 (otherwise than because of paragraph 118.2(2)(b.1)) for the year by the individual or by any other person" = true ∧
    x.premise "A is the appropriate percentage for the year, taken at 14% (s. 248(1) with s. 117(2)(a))" = true ∧
    x.premise "B is $6,000, a specified amount indexed by s. 117.1(2)(l) (ITA-117.1-1), not applied in the typed formula" = true ∧
    x.premise "the individual has not attained the age of 18 years before the end of the year" = true ∧
    x.premise "C is the amount, if any, by which $3,500 exceeds the amount, if any, by which (A) the total of all amounts paid in the year for the care or supervision of the individual and included in computing a deduction under section 63, 64 or 118.2 for a taxation year (input careAmt) exceeds (B) $2,050" = true ∧
    x.premise "the $3,500 and $2,050 are specified amounts indexed by s. 117.1(2)(l) (ITA-117.1-1), not applied in the typed formula" = true ∧
    x.defeats "118.2(2)(b.1)" = false ∧
    x.invoked "Disability tax credit with the supplement for under-18s: where the conditions of ITA-118.3-1 hold and the individual has not attained 18 before the end of the year, C is the amount, if any, by which (i) $3,500 exceeds (ii) the amount, if any, by which (A) the total of all amounts paid in the year for the care or supervision of the individual and included in computing a deduction under s. 63, 64 or 118.2 for a taxation year exceeds (B) $2,050. The typed formula is A x [$6,000 + excess($3,500, excess(careAmt, $2,050))], where careAmt is the total in (A), a sum over a variable set of payments and so an input. The printed amounts are carried unindexed (s. 117.1(2)(l)). The statute states no floor and this formula needs none." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_3_1_U18, and_assoc]

end rule_ITA_118_3_1_U18

namespace rule_ITA_118_3_1_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_3_1_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister and an individual claiming under s. 118.3(1)(a.1)" = true ∧
    x.premise "the time spent on administering therapy includes only time spent on activities that require the individual to take time away from normal everyday activities in order to receive the therapy" = true ∧
    x.premise "it includes time directly related to determining a daily-adjusted medication dosage, or the amount of a compound that can be safely consumed with a medical food or formula" = true ∧
    x.premise "for a child unable to perform the activities because of the child's age, it includes the time spent by another person to perform or supervise those activities for the child; for an individual unable to perform them because of the effects of an impairment or impairments, it includes the time required to be spent by another person to assist the individual in performing them" = true ∧
    x.premise "it does not include time spent on dietary or exercise regimes (other than those in (b)), travel, medical appointments (other than for therapy or to determine a daily dosage), shopping for medication, or recuperation after therapy (other than medically required recuperation)" = true ∧
    x.premise "the thresholds are two times each week and an average of not less than 14 hours a week" = true ∧
    x.candidate "Time spent on therapy: in deciding whether therapy is required at least two times each week for a total averaging not less than 14 hours a week, the time (a) includes only activities that require the individual to take time away from normal everyday activities to receive the therapy, (b) for therapy requiring a medication dosage adjusted daily, or daily consumption of a medical food or formula to limit a compound, includes time directly related to determining the dosage or amount, (c) for a child unable, because of age, to perform the activities, or an individual unable because of the impairment, includes (for a child unable because of age) the time spent by another person to perform or supervise those activities for the child, or (for an individual unable because of the effects of an impairment) the time required to be spent by another person to assist the individual in performing those activities, and (d) does not include time on dietary or exercise regimes (other than those in (b)), travel, medical appointments (other than to receive therapy or determine a daily dosage), shopping for medication, or recuperation after therapy (other than medically required recuperation). Not typed: the weekly average of hours is an aggregation over a variable set of activities." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_3_1_1, and_assoc]

end rule_ITA_118_3_1_1

namespace rule_ITA_118_3_1_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_3_1_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual diagnosed with type 1 diabetes mellitus" = true ∧
    x.premise "the individual is diagnosed with type 1 diabetes mellitus" = true ∧
    x.premise "the individual is deemed to require therapy at least two times each week for a total duration averaging not less than 14 hours a week" = true ∧
    x.candidate "Type 1 diabetes: despite s. 118.3(1.1), an individual who is diagnosed with type 1 diabetes mellitus is deemed to require therapy to be administered at least two times each week for a total duration averaging not less than 14 hours a week. That meets only the limb of s. 118.3(1)(a.1)(ii); the limbs (i) (therapy essential to sustain a vital function) and (iii) (no significant benefit to persons not so impaired) still have to hold." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_3_1_2, and_assoc]

end rule_ITA_118_3_1_2

namespace rule_ITA_118_3_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_3_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual who supports a person with an impairment, in respect of the unused part of that person's amount" = true ∧
    x.premise "(a) the person is resident in Canada at any time in the year and is entitled to deduct an amount under subsection 118.3(1) for the year" = true ∧
    x.premise "the person is not a person for whom that person's spouse or common-law partner deducts an amount under section 118 or 118.8 (118.8: named cross-block gap, claim #60)" = true ∧
    x.premise "(a)(i) the individual claimed for the year a deduction under subsection 118(1) because of paragraph (b) of the description of B there, or because of paragraph (d) where the person is a parent, grandparent, child, grandchild, brother, sister, aunt, uncle, nephew or niece of the individual or of the individual's spouse or common-law partner (s. 118(1)(b) and (d): named cross-block gaps, claim #60)" = true ∧
    x.premise "(a)(ii) or the individual could have claimed such a deduction if the person had no income for the year and was 18 or over before the end of the year, and for clause (i)(A) the individual were not married or not in a common-law partnership (the individual is not married, or is not in a common-law partnership: either alone satisfies the test)" = true ∧
    x.premise "(b) no amount in respect of remuneration for an attendant, or care in a nursing home, because of the person's impairment, is included in a deduction under section 118.2 (other than under paragraph 118.2(2)(b.1)) for the year by the individual or any other person" = true ∧
    x.premise "(c) is the amount deductible under subsection 118.3(1) for the person (input depDisCred); (d) is the person's tax payable for the year before any deductions under Division E other than sections 118 to 118.07 and 118.7 (input depTax)" = true ∧
    x.premise "the amount is the amount, if any, by which (c) exceeds (d)" = true ∧
    x.defeats "118.2(2)(b.1)" = false ∧
    x.invoked "Transfer from a dependant: for the purpose of computing the individual's tax payable for the year, the individual may deduct the amount, if any, by which (c) the amount deductible under s. 118.3(1) in computing that person's tax payable for the year exceeds (d) that person's tax payable for the year before any deductions under Division E (other than under ss. 118 to 118.07 and 118.7), where the person is resident in Canada at any time in the year and entitled to deduct under s. 118.3(1), is not a person for whom the person's spouse or common-law partner deducts an amount under s. 118 or 118.8, the individual claimed for the year a deduction under s. 118(1) because of paragraph (b) of the description of B there, or paragraph (d) for a listed relative, or could have claimed it if the person had no income and was 18 or over (and, for the first case, the individual were not married or not in a common-law partnership), and no attendant or nursing-home remuneration for the person is included in a s. 118.2 deduction (other than under 118.2(2)(b.1)) by anyone. The typed formula is excess(depDisCred, depTax), the person's s. 118.3(1) credit less that person's tax payable. Named cross-block gaps, held by claim #60 (ita-seniors-families): s. 118(1)(b) and (d) as claimed, s. 118(6) and s. 118.8, and the relationship terms of s. 251 are not encoded. Tax payable before Division E deductions is computed outside this block. The amount deductible under s. 118.3(1) is fixed by ITA-118.3-1 and ITA-118.3-1-U18, which are permission rules and so are named here, not linked (defLinks resolve to definition rules only). The impairment is read as a mental or physical impairment, not as the severe and prolonged impairment of paragraph (1)(a), so ITA-118.3-1-IMP is not linked." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_3_2, and_assoc]

end rule_ITA_118_3_2

namespace rule_ITA_118_3_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_3_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "individuals entitled to a deduction under section 118.3(2) in respect of the same person" = true ∧
    x.premise "more than one individual is entitled to deduct an amount under subsection 118.3(2) for a taxation year in respect of the same person" = true ∧
    x.premise "if the individuals cannot agree on the portion each can deduct, the Minister may fix the portions" = true ∧
    x.performed "Partial dependency: where more than one individual is entitled to deduct under s. 118.3(2) for a year in respect of the same person, the total of all amounts so deductible shall not exceed the maximum that would be deductible by one individual who was the only one entitled, and where they cannot agree on the portions the Minister may fix them. Not typed: the spec has no aggregation over a set of claimants. The cap operates on the amount deductible under s. 118.3(2) (ITA-118.3-2, a permission rule, so named and not linked, as defLinks resolve to definition rules only); the Minister's power to fix the portions is carried in this rule's statement and conditions, as in the other apportionment rules of the block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_3_3, and_assoc]

end rule_ITA_118_3_3

namespace rule_ITA_118_3_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_3_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person referred to in subsection 118.3(1) or (2) or section 118.8 whom the Minister asks for information about an impairment" = true ∧
    x.premise "a claim under section 118.3 or 118.8 is made in respect of an individual's impairment" = true ∧
    x.premise "the Minister requests in writing information about the impairment, its effects on the individual and, where applicable, the therapy required to be administered" = true ∧
    x.premise "the request is to a person referred to in subsection 118.3(1) or (2) or section 118.8" = true ∧
    x.premise "the information is provided in writing" = true ∧
    x.premise "if provided by a person referred to in paragraph 118.3(1)(a.2) or (a.3), it is deemed to be included in a certificate in prescribed form" = true ∧
    x.performed "Additional information: where a claim under s. 118.3 or s. 118.8 is made in respect of an individual's impairment and the Minister requests in writing information about the impairment, its effects and, where applicable, the therapy required, from a person referred to in s. 118.3(1) or (2) or s. 118.8, that person shall provide it in writing; if it is provided by a person referred to in s. 118.3(1)(a.2) or (a.3), it is deemed to be included in a certificate in prescribed form. Section 118.8 is held by claim #60 and not encoded." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_3_4, and_assoc]

end rule_ITA_118_3_4

namespace rule_ITA_118_4_1_A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_4_1_A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the impairment has lasted, or can reasonably be expected to last, for a continuous period of at least 12 months" = true ∧
    x.candidate "Prolonged: for s. 6(16) (outside this block), ss. 118.2 and 118.3 and s. 118.4(1), an impairment is prolonged where it has lasted, or can reasonably be expected to last, for a continuous period of at least 12 months." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_4_1_A, and_assoc]

end rule_ITA_118_4_1_A

namespace rule_ITA_118_4_1_B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_4_1_B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "all or substantially all of the time, even with therapy and the use of appropriate devices and medication" = true ∧
    x.premise "the individual is blind or is unable (or requires an inordinate amount of time) to perform a basic activity of daily living" = true ∧
    x.candidate "Marked restriction (for s. 6(16) (outside this block), ss. 118.2 and 118.3 and s. 118.4(1)): an individual's ability to perform a basic activity of daily living is markedly restricted only where all or substantially all of the time, even with therapy and appropriate devices and medication, the individual is blind or is unable (or requires an inordinate amount of time) to perform a basic activity of daily living. 'All or substantially all of the time' and 'inordinate' are questions of degree, not typed." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_4_1_B, and_assoc]

end rule_ITA_118_4_1_B

namespace rule_ITA_118_4_1_B1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_4_1_B1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "all or substantially all of the time, even with therapy and the use of appropriate devices and medication" = true ∧
    x.premise "the ability to perform more than one basic activity of daily living (including the ability to see) is significantly restricted" = true ∧
    x.premise "the cumulative effect of those restrictions is tantamount to the individual's ability to perform a basic activity of daily living being markedly restricted" = true ∧
    x.candidate "Equivalent of a marked restriction (for s. 6(16) (outside this block), ss. 118.2 and 118.3 and s. 118.4(1)): an individual is considered to have it only where all or substantially all of the time, even with therapy and appropriate devices and medication, the ability to perform more than one basic activity of daily living (including, for this purpose, the ability to see) is significantly restricted and the cumulative effect of the restrictions is tantamount to a basic activity being markedly restricted." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_4_1_B1, and_assoc]

end rule_ITA_118_4_1_B1

namespace rule_ITA_118_4_1_C

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_4_1_C x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(i) mental functions necessary for everyday life" = true ∧
    x.premise "(ii) feeding oneself or dressing oneself" = true ∧
    x.premise "(iii) speaking so as to be understood, in a quiet setting, by another person familiar with the individual" = true ∧
    x.premise "(iv) hearing so as to understand, in a quiet setting, another person familiar with the individual" = true ∧
    x.premise "(v) eliminating (bowel or bladder functions)" = true ∧
    x.premise "(vi) walking" = true ∧
    x.candidate "Basic activity of daily living (for s. 6(16) (outside this block), ss. 118.2 and 118.3 and s. 118.4(1)): in relation to an individual, (i) mental functions necessary for everyday life, (ii) feeding oneself or dressing oneself, (iii) speaking so as to be understood, in a quiet setting, by another person familiar with the individual, (iv) hearing so as to understand, in a quiet setting, another person familiar with the individual, (v) eliminating (bowel or bladder functions), or (vi) walking. The mental functions necessary for everyday life are described, non-exhaustively (\"include\"), in paragraph (c.1), and the exclusions are in (d) to (f)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_4_1_C, and_assoc]

end rule_ITA_118_4_1_C

namespace rule_ITA_118_4_1_C1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_4_1_C1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(i) attention" = true ∧
    x.premise "(ii) concentration" = true ∧
    x.premise "(iii) memory" = true ∧
    x.premise "(iv) judgement" = true ∧
    x.premise "(v) perception of reality" = true ∧
    x.premise "(vi) problem solving" = true ∧
    x.premise "(vii) goal setting" = true ∧
    x.premise "(viii) regulation of behaviour and emotions" = true ∧
    x.premise "(ix) verbal and non-verbal comprehension" = true ∧
    x.premise "(x) adaptive functioning (English text followed; the French (x) is \"l'apprentissage fonctionnel à l'indépendance\", functional learning toward independence)" = true ∧
    x.candidate "Mental functions necessary for everyday life (for s. 6(16) (outside this block), ss. 118.2 and 118.3 and s. 118.4(1)) include attention, concentration, memory, judgement, perception of reality, problem solving, goal setting, regulation of behaviour and emotions, verbal and non-verbal comprehension, and adaptive functioning. The French (x) reads \"l'apprentissage fonctionnel à l'indépendance\" (functional learning toward independence), not the same expression; the English text is followed and the divergence is recorded for the shared-meaning question." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_4_1_C1, and_assoc]

end rule_ITA_118_4_1_C1

namespace rule_ITA_118_4_1_D

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_4_1_D x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "no activity other than those in paragraph (c) is a basic activity of daily living, including working, housekeeping or a social or recreational activity" = true ∧
    x.candidate "Exclusion, for greater certainty (for s. 6(16) (outside this block), ss. 118.2 and 118.3 and s. 118.4(1)): no other activity, including working, housekeeping or a social or recreational activity, is a basic activity of daily living." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_4_1_D, and_assoc]

end rule_ITA_118_4_1_D

namespace rule_ITA_118_4_1_E

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_4_1_E x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "feeding oneself does not include any of the activities of identifying, finding, shopping for or otherwise procuring food" = true ∧
    x.premise "it does not include preparing food to the extent that the time associated with it would not have been necessary in the absence of a dietary restriction or regime" = true ∧
    x.candidate "For s. 6(16) (outside this block), ss. 118.2 and 118.3 and s. 118.4(1), feeding oneself does not include (i) identifying, finding, shopping for or otherwise procuring food, or (ii) preparing food to the extent the time would not have been necessary in the absence of a dietary restriction or regime." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_4_1_E, and_assoc]

end rule_ITA_118_4_1_E

namespace rule_ITA_118_4_1_F

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_4_1_F x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "dressing oneself does not include any of the activities of identifying, finding, shopping for or otherwise procuring clothing" = true ∧
    x.candidate "For s. 6(16) (outside this block), ss. 118.2 and 118.3 and s. 118.4(1), dressing oneself does not include identifying, finding, shopping for or otherwise procuring clothing." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_4_1_F, and_assoc]

end rule_ITA_118_4_1_F

namespace rule_ITA_118_4_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_4_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the person is authorized to practise as the named practitioner" = true ∧
    x.premise "(a) for a service rendered to a taxpayer, under the laws of the jurisdiction in which the service is rendered" = true ∧
    x.premise "(b) for a certificate issued in respect of a taxpayer, under the laws of the jurisdiction in which the taxpayer resides or of a province" = true ∧
    x.premise "(c) for a prescription issued for property provided to or for the use of a taxpayer, under the laws of the jurisdiction in which the taxpayer resides, of a province or of the jurisdiction in which the property is provided" = true ∧
    x.candidate "References to practitioners: for ss. 63, 64, 118.2, 118.3 and 118.6, a reference to an audiologist, dentist, medical doctor, medical practitioner, nurse, nurse practitioner, occupational therapist, optometrist, pharmacist, physiotherapist, psychologist or speech-language pathologist is a reference to a person authorized to practise as such, (a) for a service rendered to a taxpayer, under the laws of the jurisdiction where the service is rendered, (b) for a certificate issued in respect of a taxpayer, under the laws of the jurisdiction where the taxpayer resides or of a province, and (c) for a prescription issued for property provided to or for the use of a taxpayer, under the laws of the jurisdiction where the taxpayer resides, of a province or of the jurisdiction where the property is provided. Not encoded: the practitioner lists and the jurisdictional licensing laws are external sets, which the spec cannot express." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_4_2, and_assoc]

end rule_ITA_118_4_2

namespace rule_ITA_118_1_1_TCG

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_1_TCG x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "each gift is made to a qualified donee (s. 248(1), not encoded)" = true ∧
    x.premise "the gift is made in a taxation year that is not a year for which an amount is deducted under subsection 110(2) in computing the individual's taxable income" = true ∧
    x.premise "the gift is made by the individual or the individual's spouse or common-law partner in the particular year or any of the five preceding taxation years (a trust: by the trust in those years; estates and deaths: the sub-cases of subparagraphs (c)(i)(B) and (C) and (ii)(B) and (C))" = true ∧
    x.premise "the eligible amount (s. 248(31)) counts only to the extent it is not otherwise included in determining an amount that is deducted under this section in computing any individual's tax payable under this Part for any taxation year" = true ∧
    x.premise "a gift any part of whose eligible amount is included in the total cultural gifts or the total ecological gifts of any individual for any taxation year is excluded" = true ∧
    x.premise "aggregation over the gifts and over the six years is not typed (input charGifts)" = true ∧
    x.candidate "Total charitable gifts of an individual for a particular year: the total of the eligible amounts (s. 248(31)) of gifts, other than gifts also in the total cultural or ecological gifts, made (a) to a qualified donee, (b) in a year for which no s. 110(2) deduction is made, and (c) by the individual or the spouse or partner in the particular year or any of the five preceding years (for a trust, by the trust in those years, with the estate rules for deaths), to the extent not otherwise included in determining an amount deducted under this section in computing any individual's tax payable under this Part for any taxation year (so a deduction by the spouse or partner uses the gift up too). The total is an aggregation over a variable set of gifts and over up to six years, with a year-by-year used-up state; it is not typed. The formulas below take it as the input charGifts." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_1_TCG, and_assoc]

end rule_ITA_118_1_1_TCG

namespace rule_ITA_118_1_1_TCUL

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_1_TCUL x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the object is one the Canadian Cultural Property Export Review Board has determined meets the criterion of paragraph 29(3)(b) of the Cultural Property Export and Import Act (the French text reads paragraph 29(3) without the letter; English followed)" = true ∧
    x.premise "the gift is made to an institution or public authority in Canada that is, at the time the gift is made, designated under subsection 32(2) of that Act, generally or for a specified purpose related to the object" = true ∧
    x.premise "the gift is made by the individual or the spouse or common-law partner in the particular year or any of the five preceding taxation years (trust and death sub-cases as paragraph (c) of this definition sets them out in full; the estate limbs in (c)(i)(C) and (c)(ii)(B)(II) apply where subsection (5.1) applies to the gift: gate ITA-118.1-5.1, not linked as it is not a definition-kind rule)" = true ∧
    x.premise "the eligible amount counts only to the extent it is not otherwise included in determining an amount that is deducted under this section in computing any individual's tax payable under this Part for any taxation year" = true ∧
    x.premise "aggregation over the gifts and over the six years is not typed (input culGifts)" = true ∧
    x.candidate "Total cultural gifts of an individual for a particular year: the total of the eligible amounts of gifts of an object the Canadian Cultural Property Export Review Board has determined meets the criterion in paragraph 29(3)(b) of the Cultural Property Export and Import Act, made to an institution or public authority in Canada that is, at the time the gift is made, designated under subsection 32(2) of that Act, by the individual or spouse or partner in the particular year or any of the five preceding years (with the trust and estate cases that paragraph (c) of the definition sets out in full; its estate limbs apply where subsection (5.1) applies to the gift, the gate ITA-118.1-5.1, named here and not linked because defLinks accept definition-kind rules only and ITA-118.1-5.1 points back at this definition by its subjectTo edge), to the extent not otherwise included in determining an amount deducted under this section in computing any individual's tax payable under this Part for any taxation year. Aggregation over gifts and years is not typed; the input is culGifts." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_1_TCUL, and_assoc]

end rule_ITA_118_1_1_TCUL

namespace rule_ITA_118_1_1_TECO

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_1_TECO x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the gift is of land (including a covenant or easement to which land is subject and, in Quebec, a personal servitude with a term of not less than 100 years or a real servitude, which has no minimum term) whose fair market value is certified by the Minister of the Environment, and that is certified by that Minister, or by a person designated by that Minister, to be ecologically sensitive land, the conservation and protection of which is, in the opinion of that Minister or the designated person, important to the preservation of Canada's environmental heritage" = true ∧
    x.premise "the gift is made to a qualified donee that is the Crown in right of Canada or a province, a municipality in Canada or a municipal or public body performing a function of government in Canada that is approved by that Minister or the designated person in respect of the gift, or a registered charity (other than a private foundation) one of whose main purposes is, in the opinion of that Minister, the conservation and protection of Canada's environmental heritage, and that is approved by that Minister or the designated person in respect of the gift" = true ∧
    x.premise "the gift is made by the individual or the spouse or common-law partner in the particular year or any of the 10 preceding taxation years (trust and death sub-cases as in the definition of total charitable gifts)" = true ∧
    x.premise "the eligible amount counts only to the extent it is not otherwise included in determining an amount that is deducted under this section in computing any individual's tax payable under this Part for any taxation year, and a gift any part of whose eligible amount is included in the total cultural gifts of any individual for any taxation year is excluded" = true ∧
    x.premise "aggregation over the gifts and over the eleven years is not typed (input ecoGifts)" = true ∧
    x.candidate "Total ecological gifts of an individual for a particular year: the total of the eligible amounts of gifts of ecologically sensitive land (or a covenant, easement or servitude to which land is subject) whose fair market value is certified by the Minister of the Environment and that is certified by that Minister, or by a person designated by that Minister, to be ecologically sensitive land whose conservation and protection is, in the opinion of that Minister or the designated person, important to the preservation of Canada's environmental heritage, made to a qualified donee that is the Crown, a municipality or public body approved by that Minister or the designated person in respect of the gift, or a registered charity (other than a private foundation) one of whose main purposes is, in the opinion of that Minister, the conservation and protection of Canada's environmental heritage, and that is approved by that Minister or the designated person in respect of the gift, by the individual or spouse or partner in the particular year or any of the 10 preceding years, to the extent not otherwise included in determining an amount deducted under this section in computing any individual's tax payable under this Part for any taxation year, and other than a gift any part of whose eligible amount is included in the total cultural gifts of any individual for any taxation year. Aggregation over gifts and years is not typed; the input is ecoGifts." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_1_TECO, and_assoc]

end rule_ITA_118_1_1_TECO

namespace rule_ITA_118_1_1_TG

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_1_TG x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "charGifts, culGifts and ecoGifts are the totals of ITA-118.1-1-TCG, ITA-118.1-1-TCUL and ITA-118.1-1-TECO (inputs)" = true ∧
    x.premise "the individual does not die in the year or in the following taxation year: otherwise ITA-118.1-1-TG-DEATH applies" = true ∧
    x.premise "inc is the individual's income for the year" = true ∧
    x.premise "0.75A + 0.25(B + C + D - E), A being income for the year and B, C, D, E the totals over the individual's gifts described in the definition (inputs giftGainB, giftGainC, giftRecapD, giftExclE)" = true ∧
    x.premise "the individual's total charitable gifts are limited to the least of themselves, income for the year, and that formula" = true ∧
    x.candidate "Total gifts of an individual for a year, where the individual does not die in the year or the following year: (a) the least of (i) total charitable gifts and (iii) the lesser of income for the year and 0.75A + 0.25(B + C + D - E), plus (c) total cultural gifts and (d) total ecological gifts. A is income for the year; B, C, D and E are totals over the gifts and dispositions of the individual (taxable capital gains on gifts, gains under s. 40(1.01), s. 13(1) recapture on gifts of depreciable property, and the s. 110.6 deduction on those gains), each an aggregation over a variable set of dispositions that is not typed, so they are the inputs giftGainB, giftGainC, giftRecapD and giftExclE. The 75% net-income limit is the typed 0.75A; the 25% add-back is the typed 0.25(B + C + D - E). Paragraph (b) is repealed. Under ITA s. 257 (negative formula amounts deemed nil), the algebraic formula 0.75A + 0.25(B + C + D - E) is floored at zero. The cultural and ecological totals carry no income limit in this text. The case of the year of death is ITA-118.1-1-TG-DEATH. The deeming and the amounts it needs from the gift itself (fair market value, proceeds, adjusted cost base, advantage) are not typed beyond the formula stated: the spec has no tax-base or property model." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_1_TG, and_assoc]

end rule_ITA_118_1_1_TG

namespace rule_ITA_118_1_1_TG_DEATH

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_1_TG_DEATH x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the individual dies in the year or in the following taxation year" = true ∧
    x.premise "the total charitable gifts are limited to the individual's income for the year (input inc)" = true ∧
    x.premise "the total cultural gifts and total ecological gifts are added in full (inputs culGifts and ecoGifts)" = true ∧
    x.candidate "Total gifts of an individual for a year where the individual dies in the year or in the following taxation year: (a) the lesser of total charitable gifts and (ii) income for the year (a 100% net-income limit), plus total cultural gifts and total ecological gifts. The other case is ITA-118.1-1-TG. The deeming and the amounts it needs from the gift itself (fair market value, proceeds, adjusted cost base, advantage) are not typed beyond the formula stated: the spec has no tax-base or property model." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_1_TG_DEATH, and_assoc]

end rule_ITA_118_1_1_TG_DEATH

namespace rule_ITA_118_1_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual making a gift" = true ∧
    x.premise "a receipt for the gift containing prescribed information (not encoded) is filed with the Minister" = true ∧
    x.premise "for a gift of the cultural kind, the certificate under subsection 33(1) of the Cultural Property Export and Import Act is also filed" = true ∧
    x.premise "for a gift of the ecological kind, both certificates referred to in the definition are also filed" = true ∧
    x.premise "if not, the eligible amount is not in the total charitable, cultural or ecological gifts" = true ∧
    x.performed "Proof of gift: the eligible amount of a gift is not included in the total charitable, cultural or ecological gifts unless the making of the gift is evidenced by filing with the Minister a receipt containing prescribed information and, for a cultural gift, the certificate under subsection 33(1) of the Cultural Property Export and Import Act, and for an ecological gift, both certificates. Prescribed information is regulation and not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_2, and_assoc]

end rule_ITA_118_1_2

namespace rule_ITA_118_1_2_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_2_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual making a gift" = true ∧
    x.premise "the gift is described in the definition of total charitable gifts, total cultural gifts or total ecological gifts" = true ∧
    x.premise "amounts for gifts made in earlier taxation years that can be considered used are so considered first" = true ∧
    x.premise "multi-year ordering is not typed" = true ∧
    x.candidate "Ordering of gifts: for determining total charitable, cultural and ecological gifts for a year, no amount for a gift made in a particular year is considered used in a deduction under this section until the amounts for gifts of earlier years that can be so considered have been. This is a first-in, first-out rule over the gifts of earlier years and over what each year's claim used; it needs a per-year state and is not typed." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_2_1, and_assoc]

end rule_ITA_118_1_2_1

namespace rule_ITA_118_1_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual computing the tax payable under Part I for a taxation year" = true ∧
    x.premise "the individual is not a trust, or is a graduated rate estate or a qualified disability trust (s. 122(3), not encoded): the trust case is ITA-118.1-3-TRUST" = true ∧
    x.premise "A is the appropriate percentage for the year, taken at 14% (s. 248(1) with s. 117(2)(a))" = true ∧
    x.premise "B is the lesser of $200 and the individual's total gifts for the year (input totGifts)" = true ∧
    x.premise "C is the highest individual percentage for the year, 33% (s. 248(1) with s. 117(2)(e))" = true ∧
    x.premise "D is the lesser of (i) the excess of total gifts over $200 and (ii) the excess of the amount taxable for the year (input amtTax) over the first dollar amount for the year referred to in paragraph 117(2)(e) ($253,414)" = true ∧
    x.premise "E is 29%, and F is the excess of total gifts over the total of $200 and D" = true ∧
    x.premise "the $253,414 is a specified amount indexed by s. 117.1(2)(d) (ITA-117.1-1), not applied in the typed formula" = true ∧
    x.premise "the individual claims the amount: the formula is the cap" = true ∧
    x.invoked "Gifts credit, individual other than a trust (or a graduated rate estate or qualified disability trust): in computing tax payable under Part I, the individual may deduct such amount as the individual claims, not exceeding A x B + C x D + E x F, where A is the appropriate percentage (14%), B is the lesser of $200 and total gifts, C is the highest individual percentage (33%: the highest percentage in s. 117(2), by s. 248(1) and s. 117(2)(e)), D is the lesser of (i) total gifts over $200 and (ii) the amount taxable for the year (s. 117(2)) over the first dollar amount of s. 117(2)(e) ($253,414), E is 29% and F is total gifts over the total of $200 and D. The three tiers are 14% on the first $200, 33% on gifts within the part of the amount taxable above $253,414, and 29% on the rest. The typed formula is the maximum deductible and takes total gifts as totGifts (ITA-118.1-1-TG or -TG-DEATH) and the amount taxable as amtTax. The $200 is not a specified amount of s. 117.1(2); the $253,414 is (117.1(2)(d)) and is printed unindexed. The 14% and the 33% are read from s. 117(2) and s. 248(1), which print rates for years after 2024. The carry-forward over the five years is inside total gifts and is not typed. The claim is optional (such amount as the individual claims); the formula states the cap." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_3, and_assoc]

end rule_ITA_118_1_3

namespace rule_ITA_118_1_3_TRUST

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_3_TRUST x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a trust computing the tax payable under Part I for a taxation year" = true ∧
    x.premise "the individual is a trust other than a graduated rate estate or a qualified disability trust" = true ∧
    x.premise "A, B, C, E and F are as in ITA-118.1-3" = true ∧
    x.premise "D is the excess of the trust's total gifts for the year (input totGifts) over $200" = true ∧
    x.premise "the claim is optional: the formula is the cap" = true ∧
    x.invoked "Gifts credit, trust other than a graduated rate estate or a qualified disability trust: the same maximum as ITA-118.1-3 with D equal to the amount by which the trust's total gifts for the year exceed $200 (paragraph (a) of D), with no amount-taxable limit. F is then nil, so the credit is 14% on the first $200 and the highest individual percentage (33%) on the rest. The graduated rate estate and qualified disability trust (s. 122(3) and s. 248(1)) are not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_3_TRUST, and_assoc]

end rule_ITA_118_1_3_TRUST

namespace rule_ITA_118_1_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual making a gift" = true ∧
    x.premise "the individual dies before 2016" = true ∧
    x.premise "one of the former subsections (4), (5), (5.2), (5.3), (7) or (7.1) applied to deem the gift to have been made at a time before the death" = true ∧
    x.premise "the gift is deemed not to have been made by any other taxpayer or at any other time" = true ∧
    x.candidate "Deaths before 2016: if an individual dies before 2016 and any of subsections (4), (5), (5.2), (5.3), (7) and (7.1), as they read for the year of death, applied to deem the individual to have made a gift before the death, the gift is for this section deemed not to have been made by any other taxpayer or at any other time. The old text of those subsections is not in the consolidation and is not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_4, and_assoc]

end rule_ITA_118_1_4

namespace rule_ITA_118_1_4_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_4_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual making a gift" = true ∧
    x.premise "an estate arises on and as a consequence of the death after 2015 of an individual" = true ∧
    x.premise "the gift is made by the individual by the individual's will, deemed by subsection (5.2) to have been made in respect of the death, or made by the estate" = true ∧
    x.defeats "118.1(5)" = false ∧
    x.candidate "Deaths after 2015: subsection (5) applies to a gift if an estate arises on and as a consequence of the death after 2015 of an individual and the gift is (a) made by the individual by will, (b) deemed by subsection (5.2) to have been made in respect of the death, or (c) made by the estate." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_4_1, and_assoc]

end rule_ITA_118_1_4_1

namespace rule_ITA_118_1_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual making a gift" = true ∧
    x.premise "subsection (5) applies to the gift under subsection (4.1)" = true ∧
    x.premise "the gift is deemed to be made by the estate referred to in subsection (4.1) and not by any other taxpayer" = true ∧
    x.premise "the gift is deemed to be made, subject to subsection (13), at the time the property that is the subject of the gift is transferred to the donee and not at any other time" = true ∧
    x.defeats "118.1(4.1)" = false ∧
    x.defeats "118.1(5.2)" = false ∧
    x.defeats "118.1(13)" = false ∧
    x.candidate "If subsection (5) applies to a gift (see ITA-118.1-4.1), then for the purposes of the Act, other than subsections (4.1) and (5.2), the gift is deemed to be made by the estate and not by any other taxpayer and, subject to subsection (13), at the time the property is transferred to the donee and not at any other time." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_5, and_assoc]

end rule_ITA_118_1_5

namespace rule_ITA_118_1_5_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_5_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual making a gift" = true ∧
    x.premise "the gift is made by the individual's graduated rate estate (determined without reference to paragraph (a) of its definition in subsection 248(1))" = true ∧
    x.premise "the gift is made no more than 60 months after the individual's death and the death occurs after 2015" = true ∧
    x.premise "the gift is deemed by subsection (5.2) to have been made in respect of the death, or its subject is property acquired by the estate on and as a consequence of the death or substituted for such property" = true ∧
    x.defeats "118.1(1)" = false ∧
    x.candidate "Gifts by graduated rate estate: subsection (5.1) applies to a gift made by an individual's graduated rate estate if the gift is made no more than 60 months after the death, the death is after 2015 and either (a) the gift is deemed by (5.2) to have been made in respect of the death, or (b) the subject of the gift is property acquired by the estate on and as a consequence of the death or substituted for it. The graduated rate estate (s. 248(1)) is not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_5_1, and_assoc]

end rule_ITA_118_1_5_1

namespace rule_ITA_118_1_5_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_5_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual making a gift" = true ∧
    x.premise "the death occurs after 2015" = true ∧
    x.premise "the transfer is of money or a negotiable instrument to a qualified donee" = true ∧
    x.premise "paragraph (a): from an insurer, as a consequence of the death and solely because of the obligations under a life insurance policy that insured the individual's life and required the individual's consent to change the recipient, to a person that was neither a policyholder nor an assignee" = true ∧
    x.premise "paragraph (b): as a consequence of the death and solely because of the donee's interest as beneficiary under an arrangement (other than one issued by a licensed annuities provider) that is a registered retirement savings plan or registered retirement income fund or was immediately before the death a TFSA, from that arrangement" = true ∧
    x.candidate "Deemed gifts, eligible transfers: for this section, money or a negotiable instrument transferred to a qualified donee is deemed to be property that is the subject of a gift made to it in respect of an individual's death, if the death occurs after 2015 and the transfer is (a) from an insurer to a person that is the qualified donee and was neither a policyholder nor assignee, as a consequence of the death and solely because of the life insurance obligations, or (b) from a registered retirement savings plan, registered retirement income fund or TFSA, as a consequence of the death and solely because of the donee's interest as beneficiary. The exclusion in (a) for a transfer that would have been included in income but for s. 70(3) is not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_5_2, and_assoc]

end rule_ITA_118_1_5_2

namespace rule_ITA_118_1_5_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_5_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual making a gift" = true ∧
    x.premise "the individual makes a gift of capital property to a qualified donee, or a non-resident makes a gift of real or immovable property situated in Canada to a prescribed donee that gives a satisfactory undertaking" = true ∧
    x.premise "the fair market value otherwise determined exceeds, for depreciable property of a prescribed class, the lesser of the undepreciated capital cost of the class at the end of the individual's year that includes that time (determined without reference to proceeds of disposition designated in respect of the property under subsection (6)) and the adjusted cost base, and in any other case the adjusted cost base to the individual immediately before that time" = true ∧
    x.defeats "118.1(6)" = false ∧
    x.candidate "Where subsection (6) applies: an individual makes at any time a gift of capital property to a qualified donee (or a non-resident makes a gift of real or immovable property situated in Canada to a prescribed donee that undertakes to hold it for the public interest) and the property's fair market value otherwise determined at that time exceeds (i) for depreciable property of a prescribed class, the lesser of the undepreciated capital cost of the class at the end of the year of the individual that includes that time (determined without reference to proceeds of disposition designated in respect of the property under subsection (6)) and the adjusted cost base, or (ii) in any other case, the adjusted cost base to the individual immediately before that time." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_5_4, and_assoc]

end rule_ITA_118_1_5_4

namespace rule_ITA_118_1_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual making a gift" = true ∧
    x.premise "subsection (6) applies in respect of the gift of property (ITA-118.1-5.4)" = true ∧
    x.premise "the individual or the individual's legal representative designates an amount in the return of income under section 150 for the year in which the gift is made" = true ∧
    x.premise "the amount designated does not exceed the fair market value of the property otherwise determined" = true ∧
    x.premise "the amount designated is not less than the greater of the advantage, if any, in respect of a gift made after December 20, 2002 and the amount determined under subparagraph (5.4)(b)(i) or (ii)" = true ∧
    x.premise "the designated amount is deemed to be the individual's proceeds of disposition and, for subsection 248(31), the fair market value of the gift" = true ∧
    x.candidate "Gifts of capital property: if subsection (6) applies (see ITA-118.1-5.4) and the individual or the legal representative designates an amount in the return of income under section 150 for the year of the gift, the amount designated is deemed to be the proceeds of disposition and, for subsection 248(31), the fair market value of the gift; it may not exceed the fair market value otherwise determined, and may not be less than the greater of (a) for gifts after December 20, 2002 the advantage, if any, and (b) the amount under subparagraph (5.4)(b)(i) or (ii). The designation is an election by the taxpayer and is not typed as an expression: the bounds are conditions." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_6, and_assoc]

end rule_ITA_118_1_6

namespace rule_ITA_118_1_7

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_7 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual making a gift" = true ∧
    x.premise "the gift is described in the definition of total charitable gifts or total cultural gifts" = true ∧
    x.premise "the property is a work of art that was created by the individual and is in the individual's inventory, that was acquired under circumstances where subsection 70(3) applies, or that was in the inventory of the particular individual who created it immediately before the death (the individual being that individual's estate)" = true ∧
    x.defeats "118.1(7.1)" = false ∧
    x.candidate "Gift of art: subsection (7.1) applies to a gift made by an individual if the gift is described in the definition of total charitable gifts or total cultural gifts and the property is a work of art that (a) was created by the individual and is in the individual's inventory, (b) was acquired by the individual in circumstances where subsection 70(3) applies, or (c) for an estate arising on the death of a particular individual who created it, was in that individual's inventory immediately before the death." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_7, and_assoc]

end rule_ITA_118_1_7

namespace rule_ITA_118_1_7_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_7_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual making a gift" = true ∧
    x.premise "subsection (7.1) applies to the gift (ITA-118.1-7)" = true ∧
    x.premise "(a)(i) for a total cultural gift, if at the time the gift is made the fair market value of the work of art exceeds its cost amount to the individual, the individual is deemed to receive at that time proceeds of disposition equal to the greater of the cost amount to the individual at that time and the amount of the advantage, if any" = true ∧
    x.premise "(a)(ii) for a total cultural gift where the individual is the graduated rate estate of a particular individual who created the work, if at the time immediately before the particular individual's death the fair market value of the work exceeds its cost amount to the particular individual, the particular individual is deemed to receive at that time proceeds of disposition equal to the cost amount to the particular individual at that time and the estate is deemed to have acquired the work at a cost equal to those proceeds" = true ∧
    x.premise "(b)(i) and (ii) for a total charitable gift, if at the time the gift is made the fair market value of the work exceeds its cost amount to the individual, the amount designated in the individual's return under section 150 for the year that includes that time is deemed to be the individual's proceeds of disposition and the fair market value of the work for subsection 248(31); a designation is of no effect to the extent it exceeds the fair market value otherwise determined or is less than the greater of the advantage, if any, and the cost amount to the individual" = true ∧
    x.premise "(b)(iii) and (iv) for a total charitable gift where the individual is the graduated rate estate of a particular individual who created the work, if at the time immediately before the particular individual's death the fair market value of the work exceeds its cost amount to the particular individual, the amount designated in the particular individual's return for the year that includes that time is deemed to be the value of the work at the time of the death and the estate is deemed to have acquired the work at a cost equal to that value; a designation is of no effect to the extent it exceeds the fair market value otherwise determined or is less than the cost amount to the particular individual (the advantage is not compared)" = true ∧
    x.candidate "Rules for a gift of art under subsection (7): (a) for a cultural gift, where the fair market value exceeds the cost amount the individual is deemed to receive proceeds equal to the greater of the cost amount and the advantage (and, where the individual is the graduated rate estate of the creator and the value at the creator's death exceeds the cost amount to the creator, the creator is deemed to receive proceeds equal to the cost amount to the creator and the estate is deemed to have acquired the work at a cost equal to those proceeds); (b) for a charitable gift, where the fair market value of the work at the time of the gift exceeds its cost amount to the individual, the amount designated in the return for the year is deemed to be the proceeds of disposition and the fair market value for subsection 248(31), but the designation has no effect to the extent it exceeds the fair market value or is less than the greater of the advantage and the cost amount (for the estate of the creator, where the value at the creator's death exceeds the cost amount to the creator, the amount designated in the creator's return is deemed to be the value of the work at death and the estate is deemed to have acquired it at a cost equal to that value, and the designation is of no effect to the extent it exceeds the fair market value or is less than the cost amount to the creator alone). Cost amount (s. 248(1)) is not encoded. The two greater-of computations (the deemed proceeds of (a)(i), and the floor of (b)(ii)(B)) are not typed: the rule fixes several distinct deemed amounts (proceeds, designated amount, fair market value, creator proceeds, estate cost) from cost amount, advantage and a designation, which the spec has no property model for, and the rule has one formula slot, so typing one comparator would present it as the rule's result. The computations are stated here and in the conditions only." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_7_1, and_assoc]

end rule_ITA_118_1_7_1

namespace rule_ITA_118_1_8

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_8 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual making a gift" = true ∧
    x.premise "the individual is a member of the partnership at the end of its fiscal period" = true ∧
    x.premise "the individual's share of the eligible amount the partnership would have made, if it were a person, is deemed to be the eligible amount of a gift to that donee by the individual" = true ∧
    x.premise "the gift is deemed made in the individual's taxation year in which the fiscal period of the partnership ends" = true ∧
    x.candidate "Gifts by partnership: if at the end of a fiscal period of a partnership an individual is a member, the individual's share of any amount that would be the eligible amount of a gift made by the partnership to any donee is deemed to be the eligible amount of a gift made to that donee by the individual in the individual's year in which the fiscal period ends. The share of a variable partnership is not typed." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_8, and_assoc]

end rule_ITA_118_1_8

namespace rule_ITA_118_1_9

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_9 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual making a gift" = true ∧
    x.premise "the individual resided in Canada near the boundary between Canada and the United States throughout the taxation year" = true ∧
    x.premise "the individual commuted to the individual's principal place of employment or business in the United States (English text followed; the French text adds regularly, \"régulièrement\")" = true ∧
    x.premise "the chief source of income of the individual for the year was that employment or business" = true ∧
    x.premise "the gift is made in the year to a religious, charitable, scientific, literary or educational organization created or organized in or under the laws of the United States that would be allowed as a deduction under the United States Internal Revenue Code" = true ∧
    x.premise "the gift is deemed to have been made to a registered charity for the definition total charitable gifts" = true ∧
    x.candidate "Commuter's charitable donations: where throughout a year an individual resided in Canada near the Canada-United States boundary, commuted to the individual's principal place of employment or business in the United States (the French text says the individual commutes regularly, \"fait régulièrement la navette\"; the English text is followed here) and had that employment or business as chief source of income, a gift in the year to a religious, charitable, scientific, literary or educational organization created or organized under United States law that would be allowed as a deduction under the United States Internal Revenue Code is deemed, for the definition of total charitable gifts, to have been made to a registered charity." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_9, and_assoc]

end rule_ITA_118_1_9

namespace rule_ITA_118_1_10

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_10 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual making a gift" = true ∧
    x.premise "the purpose is paragraph 110.1(1)(c) or the definition total cultural gifts in subsection 118.1(1)" = true ∧
    x.premise "the fair market value of the object is the value determined by the Canadian Cultural Property Export Review Board" = true ∧
    x.candidate "Fair market value of a cultural object: for paragraph 110.1(1)(c) and the definition total cultural gifts, the fair market value of an object is deemed to be the fair market value determined by the Canadian Cultural Property Export Review Board." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_10, and_assoc]

end rule_ITA_118_1_10

namespace rule_ITA_118_1_10_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_10_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual making a gift" = true ∧
    x.premise "the Canadian Cultural Property Export Review Board or the Minister of the Environment determines or redetermines an amount to be the fair market value of the property that is the subject of a gift described in paragraph 110.1(1)(a) or in the definition total charitable gifts" = true ∧
    x.premise "the gift is made by the taxpayer within the two-year period that begins at that time" = true ∧
    x.premise "the last amount so determined or redetermined within the period is deemed to be the fair market value of the gift at the time it was made and, subject to subsections (6), (7.1) and 110.1(3), the taxpayer's proceeds of disposition" = true ∧
    x.defeats "118.1(6)" = false ∧
    x.defeats "118.1(7.1)" = false ∧
    x.defeats "110.1(3)" = false ∧
    x.candidate "Determination of fair market value: for this section, subparagraph 69(1)(b)(ii), subsection 70(5) and sections 110.1 and 207.31, if the Canadian Cultural Property Export Review Board or the Minister of the Environment determines or redetermines the fair market value of a property that is the subject of a gift made by the taxpayer within the two-year period that begins at that time, the last amount so determined is deemed to be the fair market value at the time of the gift and, subject to subsections (6), (7.1) and 110.1(3), the taxpayer's proceeds of disposition." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_10_1, and_assoc]

end rule_ITA_118_1_10_1

namespace rule_ITA_118_1_10_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_10_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person who disposes or proposes to dispose of property" = true ∧
    x.premise "the person disposes or proposes to dispose of a property that would, if the disposition were made and the certificates described in paragraph 110.1(1)(d) or in the definition total ecological gifts were issued, be a gift described in those provisions" = true ∧
    x.premise "the request is by notice in writing to the Minister of the Environment" = true ∧
    x.invoked "Request for determination by the Minister of the Environment: a person who disposes or proposes to dispose of property that would be an ecological or paragraph 110.1(1)(d) gift if the certificates were issued may request, by written notice to that Minister, a determination of the fair market value." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_10_2, and_assoc]

end rule_ITA_118_1_10_2

namespace rule_ITA_118_1_10_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_10_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of the Environment" = true ∧
    x.premise "a request is made under subsection (10.2)" = true ∧
    x.premise "the Minister of the Environment makes the determination with all due dispatch and notifies the person in writing" = true ∧
    x.premise "no determination is made if the request is received after three years after the end of the person's taxation year in which the disposition occurred" = true ∧
    x.performed "Duty of the Minister of the Environment: in response to a request under subsection (10.2), that Minister shall with all due dispatch make a determination in accordance with subsection (12) or 110.1(5) and give written notice of it, except that no determination shall be made if the request is received after three years after the end of the person's taxation year in which the disposition occurred." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_10_3, and_assoc]

end rule_ITA_118_1_10_3

namespace rule_ITA_118_1_10_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_10_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of the Environment" = true ∧
    x.premise "the Minister of the Environment has notified a person under subsection (10.3) of the amount determined to be the fair market value" = true ∧
    x.premise "paragraph (a): the person's written request is made on or before the 90th day after being notified of the first determination" = true ∧
    x.premise "paragraph (b): the Minister may redetermine on the Minister's own initiative at any time" = true ∧
    x.premise "paragraph (d): a redetermination replaces all preceding determinations from the time at which the first was made" = true ∧
    x.performed "Ecological gifts, redetermination: where the Minister of the Environment has notified a person of a determined fair market value, (a) that Minister shall, on a written request made within 90 days after the first notice, confirm or redetermine it; (b) may redetermine it on the Minister's own initiative at any time; (c) shall notify the person of the confirmation or redetermination; and (d) a redetermination replaces all preceding determinations from the time of the first." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_10_4, and_assoc]

end rule_ITA_118_1_10_4

namespace rule_ITA_118_1_10_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_10_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of the Environment" = true ∧
    x.premise "the Minister determines under subsection (10.3) or redetermines under subsection (10.4) the fair market value" = true ∧
    x.premise "the property has been disposed of to a qualified donee described in paragraph 110.1(1)(d) or in the definition total ecological gifts" = true ∧
    x.premise "where more than one certificate has been issued, the last replaces all preceding certificates from the time at which the first was issued" = true ∧
    x.performed "Certificate of fair market value: where the Minister of the Environment determines or redetermines the fair market value of a property that has been disposed of to a qualified donee described in paragraph 110.1(1)(d) or in the definition total ecological gifts, that Minister shall issue a certificate stating the value to the person who made the disposition; the last certificate replaces all preceding ones from the time of the first." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_10_5, and_assoc]

end rule_ITA_118_1_10_5

namespace rule_ITA_118_1_11

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_11 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of National Revenue" = true ∧
    x.premise "a certificate issued under subsection 33(1) of the Cultural Property Export and Import Act or a court decision on an appeal under section 33.1 of that Act" = true ∧
    x.premise "or a certificate issued under subsection (10.5) or a court decision on an appeal under subsection 169(1.1)" = true ∧
    x.premise "the assessment or reassessment is made notwithstanding subsections 152(4) to (5)" = true ∧
    x.premise "English text followed (\"shall be made\", a duty); the French \"peut établir\" reads as an authority" = true ∧
    x.performed "Assessments: such assessments or reassessments of a taxpayer's tax, interest or penalties for any year shall be made as are necessary to give effect to (a) a certificate under subsection 33(1) of the Cultural Property Export and Import Act or a court decision on an appeal under section 33.1 of that Act, or (b) a certificate under subsection (10.5) or a court decision on an appeal under subsection 169(1.1). Subsections 152(4) to (5) (time limits) are not encoded. The English text says the assessments \"shall be made\" (a duty, kept as the kind); the French says the Minister \"peut établir les cotisations ou les nouvelles cotisations voulues\" (may make them, a power). The English is followed and the divergence is recorded for the shared-meaning question." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_11, and_assoc]

end rule_ITA_118_1_11

namespace rule_ITA_118_1_12

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_12 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual making a gift" = true ∧
    x.premise "the gift is described in the definition total ecological gifts and is made by an individual" = true ∧
    x.premise "the value is the amount determined by the Minister of the Environment: for land, its fair market value; for a servitude, covenant or easement, as in paragraph (b)" = true ∧
    x.premise "subject to subsection (6), the amount is also the individual's proceeds of disposition" = true ∧
    x.defeats "118.1(6)" = false ∧
    x.candidate "Ecological gifts, value: for applying subparagraph 69(1)(b)(ii), subsection 70(5), this section and section 207.31 to an ecological gift by an individual, the fair market value (or for subsection (6), the value otherwise determined) and, subject to subsection (6), the proceeds of disposition, is deemed to be the amount the Minister of the Environment determines to be (a) for land, its fair market value, or (b) for a servitude, covenant or easement, the greater of the fair market value otherwise determined and the reduction in the land's value caused by the gift. Paragraph (b) is ITA-118.1-12-B." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_12, and_assoc]

end rule_ITA_118_1_12

namespace rule_ITA_118_1_12_B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_12_B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual making a gift" = true ∧
    x.premise "the gift is a servitude, covenant or easement to which land is subject" = true ∧
    x.premise "the value is the amount determined by the Minister of the Environment to be the greater of the amounts in (i) and (ii) (ITA-118.1-12)" = true ∧
    x.premise "(i) fmvOther is the fair market value otherwise determined of the gift" = true ∧
    x.premise "(ii) landReduction is the amount by which the fair market value of the land is reduced as a result of the making of the gift" = true ∧
    x.candidate "Ecological gifts of a servitude, covenant or easement: the value is the amount the Minister of the Environment determines to be the greater of (i) the fair market value otherwise determined of the gift and (ii) the amount by which the fair market value of the land is reduced as a result of the making of the gift. The typed formula takes (i) as fmvOther and (ii) as landReduction." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_12_B, and_assoc]

end rule_ITA_118_1_12_B

namespace rule_ITA_118_1_13

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_13 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual making a gift" = true ∧
    x.premise "for the purposes of section 118.1 (other than subsection (13) itself), at a particular time an individual makes a gift of a non-qualifying security of the individual (ITA-118.1-18), including a gift that would be deemed by subsection (5) to be made then" = true ∧
    x.premise "the gift is not an excepted gift (ITA-118.1-19)" = true ∧
    x.premise "paragraph (a): except for applying subsection (6) to determine the proceeds of disposition, the gift is deemed not to have been made" = true ∧
    x.premise "paragraph (d): a designation under subsection 118.1(6) or 110.1(3) may be made in the return for the year that includes the later time of paragraph (b) or the time of disposition of paragraph (c)" = true ∧
    x.defeats "118.1(6)" = false ∧
    x.candidate "Non-qualifying securities: for the purposes of this section (other than this subsection), if at a particular time an individual makes a gift of a non-qualifying security of the individual (including a gift that would be deemed by subsection (5) to be made then) and the gift is not an excepted gift, then (a) except for applying subsection (6) to determine the proceeds of disposition, the gift is deemed not to have been made; (b) and (c) a later gift is deemed made at the later time in the two cases, ITA-118.1-13-B and ITA-118.1-13-C; and (d) a designation under subsection (6) or 110.1(3) may be made in the return for the year that includes the later time. The 60-month tests are conditions: the spec has no event timeline." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_13, and_assoc]

end rule_ITA_118_1_13

namespace rule_ITA_118_1_13_B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_13_B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual making a gift" = true ∧
    x.premise "the security ceases to be a non-qualifying security of the individual at a subsequent time within 60 months after the particular time" = true ∧
    x.premise "the donee has not disposed of the security at or before the subsequent time" = true ∧
    x.premise "the individual is deemed to have made a gift to the donee at the subsequent time" = true ∧
    x.premise "the value is the lesser of the fair market value at the subsequent time (fmvLater) and the fair market value at the particular time that would, if this Act were read without reference to this subsection, have been included in calculating the individual's total charitable gifts for a taxation year (fmvEarlier)" = true ∧
    x.candidate "Security ceases to be non-qualifying: if the security ceases to be a non-qualifying security of the individual at a subsequent time within 60 months after the particular time and the donee has not disposed of it by then, the individual is deemed to have made a gift of property at the subsequent time, valued at the lesser of the fair market value of the security at the subsequent time and its fair market value at the particular time (that would, if this Act were read without reference to subsection (13), have been included in calculating the individual's total charitable gifts for a taxation year). Typed with fmvLater and fmvEarlier." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_13_B, and_assoc]

end rule_ITA_118_1_13_B

namespace rule_ITA_118_1_13_C

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_13_C x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual making a gift" = true ∧
    x.premise "the security is disposed of by the donee within 60 months after the particular time" = true ∧
    x.premise "paragraph (b) does not apply to the security" = true ∧
    x.premise "the individual is deemed to have made a gift to the donee of property at the time of the disposition" = true ∧
    x.premise "the value is the lesser of the fair market value of any consideration (other than a non-qualifying security of any person) received by the donee for the disposition (considRecvd) and the fair market value of the security at the particular time that would, if this Act were read without reference to this subsection, have been included in calculating the individual's total charitable gifts for a taxation year (fmvEarlier)" = true ∧
    x.candidate "Security disposed of by the donee: if the security is disposed of by the donee within 60 months after the particular time and paragraph (b) does not apply, the individual is deemed to have made a gift at the time of the disposition, valued at the lesser of the fair market value of any consideration (other than a non-qualifying security of any person) received by the donee (considRecvd) and the fair market value of the security at the particular time that would, if this Act were read without reference to subsection (13), have been included in calculating the individual's total charitable gifts for a taxation year (fmvEarlier)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_13_C, and_assoc]

end rule_ITA_118_1_13_C

namespace rule_ITA_118_1_13_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_13_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual making a gift" = true ∧
    x.premise "as part of a series of transactions the individual makes at a particular time a gift of a particular property to a qualified donee" = true ∧
    x.premise "a particular person holds a non-qualifying security of the individual" = true ∧
    x.premise "the qualified donee acquires, directly or indirectly, a non-qualifying security of the individual or of the particular person" = true ∧
    x.defeats "118.1(13.2)" = false ∧
    x.candidate "Third-party accommodation, application: subsection (13.2) applies if, as part of a series of transactions, (a) an individual makes at a particular time a gift of a particular property to a qualified donee, (b) a particular person holds a non-qualifying security of the individual, and (c) the donee acquires, directly or indirectly, a non-qualifying security of the individual or of the particular person." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_13_1, and_assoc]

end rule_ITA_118_1_13_1

namespace rule_ITA_118_1_13_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_13_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual making a gift" = true ∧
    x.premise "subsection (13.2) applies under subsection (13.1)" = true ∧
    x.premise "(a) the fair market value of the particular property is reduced by the fair market value of the non-qualifying security acquired by the donee (ITA-118.1-13.2-A)" = true ∧
    x.premise "(b)(i) a non-qualifying security of the particular person is deemed to be one of the individual" = true ∧
    x.premise "(b)(ii) the individual is deemed to have made at the particular time a gift of the acquired non-qualifying security worth not more than the amount, if any, by which the value without paragraph (a) exceeds the value under it (ITA-118.1-13.2-B2)" = true ∧
    x.premise "(b)(iii) paragraph (13)(b) does not apply in respect of that gift" = true ∧
    x.defeats "118.1(13)(b)" = false ∧
    x.candidate "Third-party accommodation: if this subsection applies (ITA-118.1-13.1), (a) the fair market value of the particular property is deemed reduced by the fair market value of the non-qualifying security acquired by the donee (ITA-118.1-13.2-A, typed fmvOther - nqsFmv), and (b) for subsection (13) the security of the particular person is deemed a security of the individual, the individual is deemed to have made a gift of the acquired security at the particular time worth not more than the amount, if any, by which the unreduced value exceeds the reduced value (ITA-118.1-13.2-B2, floored at nil), and (13)(b) does not apply to that gift." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_13_2, and_assoc]

end rule_ITA_118_1_13_2

namespace rule_ITA_118_1_13_2_A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_13_2_A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual making a gift" = true ∧
    x.premise "subsection (13.2) applies under subsection (13.1)" = true ∧
    x.premise "the fair market value of the particular property (fmvOther) is reduced by the fair market value of the non-qualifying security acquired by the donee (nqsFmv)" = true ∧
    x.candidate "Third-party accommodation, paragraph (a): for the purposes of section 118.1 the fair market value of the particular property is deemed to be reduced by the fair market value of the non-qualifying security acquired by the donee. Typed: fmvOther - nqsFmv. The paragraph states no floor at nil and none is applied." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_13_2_A, and_assoc]

end rule_ITA_118_1_13_2_A

namespace rule_ITA_118_1_13_2_B2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_13_2_B2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual making a gift" = true ∧
    x.premise "subsection (13.2) applies under subsection (13.1)" = true ∧
    x.premise "the individual is deemed to have made at the particular time a gift of the acquired non-qualifying security" = true ∧
    x.premise "the fair market value of the gift does not exceed the amount, if any, by which the value of the particular property without reference to paragraph (a) (fmvOther) exceeds its value under paragraph (a) (fmvOther less nqsFmv)" = true ∧
    x.candidate "Third-party accommodation, paragraph (b)(ii): for subsection (13) the individual is deemed to have made, at the particular time, a gift of the acquired non-qualifying security whose fair market value does not exceed the amount, if any, by which the fair market value of the particular property determined without reference to paragraph (a) exceeds its value determined under paragraph (a). Typed: the cap, excess of fmvOther over (fmvOther - nqsFmv), floored at nil by the excess node." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_13_2_B2, and_assoc]

end rule_ITA_118_1_13_2_B2

namespace rule_ITA_118_1_13_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_13_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual making a gift" = true ∧
    x.premise "as part of a series of transactions an individual makes a gift to a qualified donee" = true ∧
    x.premise "the donee acquires a non-qualifying security of a person other than the individual or the particular person of subsection (13.1)" = true ∧
    x.premise "it may reasonably be considered, having regard to all the circumstances, that one of the purposes or results of the acquisition was to facilitate the making of the gift, directly or indirectly" = true ∧
    x.candidate "Anti-avoidance: for subsections (13.1) and (13.2), if as part of a series of transactions an individual makes a gift to a qualified donee and the donee acquires a non-qualifying security of another person and it may reasonably be considered that one purpose or result of the acquisition was to facilitate the gift, the security is deemed a non-qualifying security of the individual. Purpose is a reasonableness test and is not typed." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_13_3, and_assoc]

end rule_ITA_118_1_13_3

namespace rule_ITA_118_1_14

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_14 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual making a gift" = true ∧
    x.premise "a share that is a non-qualifying security of the individual has been acquired by the donee referred to in subsection (13) in exchange for another share that is a non-qualifying security of the individual" = true ∧
    x.premise "the exchange is by a transaction to which section 51, subparagraph 85.1(1)(a)(i) or (ii), section 86 or section 87 applies" = true ∧
    x.candidate "Exchanged security: where a share that is a non-qualifying security of an individual was acquired by a donee in exchange for another such share by a transaction to which section 51, subparagraphs 85.1(1)(a)(i) and (ii) or section 86 or 87 applies, the new share is deemed, for this subsection and subsection (13), to be the same share as the original share." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_14, and_assoc]

end rule_ITA_118_1_14

namespace rule_ITA_118_1_14_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_14_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual making a gift" = true ∧
    x.premise "a donee disposes of a beneficial interest in a trust that is a non-qualifying security of an individual in circumstances where paragraph (13)(c) would otherwise apply" = true ∧
    x.premise "the donee receives no consideration other than other non-qualifying securities of the individual" = true ∧
    x.candidate "Exchange of a beneficial interest in a trust: where a donee disposes of a beneficial interest in a trust that is a non-qualifying security of an individual, in circumstances where paragraph (13)(c) would apply, and receives no consideration other than other non-qualifying securities of the individual, the gift referred to in subsection (13) is read as a gift of those other non-qualifying securities." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_14_1, and_assoc]

end rule_ITA_118_1_14_1

namespace rule_ITA_118_1_15

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_15 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual making a gift" = true ∧
    x.premise "the individual would, but for this subsection, be deemed by subsection 118.1(13) to have made a gift after the individual's death" = true ∧
    x.premise "the gift is deemed made in the taxation year in which the individual died" = true ∧
    x.premise "the amount of interest payable under any provision of the Act is the amount it would be without this subsection" = true ∧
    x.candidate "Death of donor: if the individual would, but for this subsection, be deemed by subsection (13) to have made a gift after the individual's death, the individual is deemed for this section to have made the gift in the year of death; the interest payable under the Act is still computed as if this subsection did not apply." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_15, and_assoc]

end rule_ITA_118_1_15

namespace rule_ITA_118_1_16

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_16 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual making a gift" = true ∧
    x.premise "at a particular time an individual makes a gift of property, and if the property is a non-qualifying security of the individual the gift is an excepted gift" = true ∧
    x.premise "within 60 months after that time the donee holds a non-qualifying security of the individual acquired after the time 60 months before the gift, or the individual or a person not at arm's length uses property of the donee under an agreement made or modified after that time and not in the donee's charitable activities" = true ∧
    x.premise "the fair market value of the gift is the value otherwise determined (fmvOther) minus the total (loanbackTotal) of the consideration given by the donee to acquire the security so held or the fair market value of the property so used" = true ∧
    x.candidate "Loanbacks: where at a particular time an individual makes a gift of property (an excepted gift if the property is a non-qualifying security) and within 60 months the donee holds a non-qualifying security of the individual acquired in the preceding 60 months, or the individual or a non-arm's-length person uses property of the donee under an agreement made or modified after the time 60 months before the gift (and not in the donee's charitable activities), the fair market value of the gift is deemed to be the value otherwise determined minus the total of the consideration given by the donee to acquire the security so held and the fair market value of the property so used. Typed: fmvOther minus loanbackTotal; the total is an aggregation over securities and properties and is the input." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_16, and_assoc]

end rule_ITA_118_1_16

namespace rule_ITA_118_1_17

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_17 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer making a gift" = true ∧
    x.premise "the purpose is applying subsection (16) to a gift made at any time by the taxpayer" = true ∧
    x.premise "the value of the consideration given to acquire property described in subparagraph (16)(c)(i) or of property described in subparagraph (16)(c)(ii) is the value otherwise determined (fmvOther) minus any portion of it (appliedPortion) already applied under subsection (16) to another gift made before that time" = true ∧
    x.candidate "Ordering rule: for applying subsection (16) to the fair market value of a gift made at any time by a taxpayer, the fair market value of the consideration or property described in subparagraph (16)(c)(i) or (ii) is deemed to be that value otherwise determined minus any portion already applied under that subsection to reduce another earlier gift (typed: fmvOther minus appliedPortion)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_17, and_assoc]

end rule_ITA_118_1_17

namespace rule_ITA_118_1_18

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_18 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a) an obligation of the individual or the individual's estate, or of a person or partnership with which they do not deal at arm's length immediately after that time, other than an obligation of a financial institution to repay a deposit or an obligation listed on a designated stock exchange" = true ∧
    x.premise "(b) a share, other than one listed on a designated stock exchange, of the capital stock of a corporation with which the individual or the estate (or, for a trust, a person affiliated with the trust) does not deal at arm's length immediately after that time" = true ∧
    x.premise "(b.1) a beneficial interest of the individual or the estate in a trust that immediately after that time is affiliated with the individual or the estate, or that holds, immediately after that time, a non-qualifying security of the individual or estate, or that held, at or before that time, a share described in paragraph (b) that is, after that time, held by the donee" = true ∧
    x.premise "(c) any other security, other than one listed on a designated stock exchange, issued by the individual or the estate or by such a person or partnership (or, in the case where the person is a trust, with which the individual or estate is affiliated), the non-arm's-length (or affiliation) test applying immediately after that time" = true ∧
    x.candidate "Non-qualifying security of an individual at any time: (a) an obligation (other than a financial institution's repayment of a deposit or an obligation listed on a designated stock exchange) of the individual, the estate, or a person or partnership not at arm's length with them immediately after that time; (b) an unlisted share of a corporation not at arm's length with the individual or estate (or, for a trust, a person affiliated with the trust); (b.1) a beneficial interest of the individual or estate in a trust that immediately after that time is affiliated with the individual or estate, or that holds immediately after that time a non-qualifying security of the individual or estate, or that held at or before that time a share described in paragraph (b) that is after that time held by the donee; or (c) any other unlisted security issued by such a person (or, where the person is a trust, a person with which the individual or estate is affiliated) immediately after that time. Arm's length and affiliation (ss. 251 and 251.1) are not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_18, and_assoc]

end rule_ITA_118_1_18

namespace rule_ITA_118_1_19

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_19 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a) the security is a share" = true ∧
    x.premise "(b) the donee is not a private foundation" = true ∧
    x.premise "(c) the taxpayer deals at arm's length with the donee (for a graduated rate estate, the individual dealt at arm's length with the donee immediately before the death and the estate deals at arm's length with the donee, determined without reference to paragraph 251(1)(b))" = true ∧
    x.premise "(d) where the donee is a charitable organization or a public foundation, the taxpayer deals at arm's length with each director, trustee, officer and like official of the donee" = true ∧
    x.candidate "Excepted gift: a gift by a taxpayer is an excepted gift if (a) the security is a share, (b) the donee is not a private foundation, (c) the taxpayer deals at arm's length with the donee (for a graduated rate estate, both the individual immediately before death and the estate), and (d) where the donee is a charitable organization or public foundation, the taxpayer deals at arm's length with each director, trustee, officer and like official of the donee." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_19, and_assoc]

end rule_ITA_118_1_19

namespace rule_ITA_118_1_20

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_20 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the corporation is a member of the Canadian Payments Association" = true ∧
    x.premise "or it is a credit union that is a shareholder or member of a body corporate or organization that is a central for the purposes of the Canadian Payments Act" = true ∧
    x.candidate "Financial institution, for subsection (18): a corporation that is (a) a member of the Canadian Payments Association, or (b) a credit union that is a shareholder or member of a body corporate or organization that is a central for the purposes of the Canadian Payments Act." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_20, and_assoc]

end rule_ITA_118_1_20

namespace rule_ITA_118_1_21

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_21 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual making a gift" = true ∧
    x.premise "an individual has granted an option to a qualified donee in a taxation year" = true ∧
    x.premise "no amount in respect of the option is included in the total charitable gifts, total cultural gifts or total ecological gifts of any taxpayer for any year, except as subsections (23) and (24) provide" = true ∧
    x.defeats "118.1(23)" = false ∧
    x.defeats "118.1(24)" = false ∧
    x.candidate "Options: subject to subsections (23) and (24), if an individual has granted an option to a qualified donee in a year, no amount in respect of the option is included in computing the total charitable, cultural or ecological gifts of any taxpayer for any year." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_21, and_assoc]

end rule_ITA_118_1_21

namespace rule_ITA_118_1_22

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_22 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual making a gift" = true ∧
    x.premise "an option to acquire a property of an individual is granted to a qualified donee" = true ∧
    x.premise "the option is exercised so that the property is disposed of by the individual and acquired by the qualified donee at a particular time" = true ∧
    x.premise "80% of the fair market value of the property at the particular time is at least the total of the consideration received by the individual from the qualified donee for the property and for the option, or the individual establishes to the satisfaction of the Minister that the granting of the option or the disposition of the property was made by the individual with the intention to make a gift to the qualified donee" = true ∧
    x.defeats "118.1(23)" = false ∧
    x.candidate "Options, application of subsection (23): an option to acquire a property of an individual is granted to a qualified donee; the option is exercised so that the property is disposed of by the individual and acquired by the donee at a particular time; and either (i) 80% of the fair market value of the property then is at least the total of the consideration received by the individual from the qualified donee for the property and for the option, or (ii) the individual establishes to the Minister's satisfaction that the granting of the option or the disposition of the property was made by the individual with the intention to make a gift to the qualified donee. The 80% test is stated as a condition; this gate has no formula (the typed formula is on ITA-118.1-23)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_22, and_assoc]

end rule_ITA_118_1_22

namespace rule_ITA_118_1_23

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_23 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual making a gift" = true ∧
    x.premise "subsection (23) applies under subsection (22)" = true ∧
    x.premise "(a) the individual is deemed to have received proceeds of disposition equal to the fair market value of the property at the particular time (optFmv)" = true ∧
    x.premise "(b) the amount included in the total charitable gifts for the year that includes the particular time is the excess of optFmv over the total of the consideration received for the property (optConsProp) and for the option (optConsOpt)" = true ∧
    x.candidate "Granting of an option: if this subsection applies (ITA-118.1-22), despite subsection 49(3), (a) the individual is deemed to receive proceeds of disposition equal to the property's fair market value at the particular time, and (b) the amount by which that fair market value exceeds the total described in subparagraph (22)(c)(i) is included in total charitable gifts for the year that includes the particular time. Typed: excess of optFmv over optConsProp + optConsOpt." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_23, and_assoc]

end rule_ITA_118_1_23

namespace rule_ITA_118_1_24_A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_24_A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual making a gift" = true ∧
    x.premise "an option to acquire a particular property of an individual is granted to a qualified donee" = true ∧
    x.premise "the option is disposed of by the qualified donee otherwise than by the exercise of the option at a particular time" = true ∧
    x.premise "the individual is deemed to have disposed of a property whose adjusted cost base to the individual immediately before the particular time is the consideration, if any, paid by the donee for the option" = true ∧
    x.premise "the proceeds are the lesser of the fair market value of the particular property at that time (optFmv) and the fair market value of any consideration, other than a non-qualifying security of any person, received by the donee for the option (considRecvd)" = true ∧
    x.candidate "Disposition of an option, deemed disposition: if an option granted to a qualified donee is disposed of by the donee otherwise than by exercise, the individual is deemed to dispose of a property whose adjusted cost base to the individual immediately before the particular time is the consideration paid by the donee for the option and whose proceeds are the lesser of the fair market value of the particular property at that time and the fair market value of any consideration (other than a non-qualifying security of any person) received by the donee for the option. Typed: lesser of optFmv and considRecvd." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_24_A, and_assoc]

end rule_ITA_118_1_24_A

namespace rule_ITA_118_1_24_B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_24_B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual making a gift" = true ∧
    x.premise "the option is disposed of as in paragraph (a)" = true ∧
    x.premise "the amount included is the excess of the proceeds of disposition under paragraph (a) (optProceeds) over the consideration paid by the donee for the option (optPaid)" = true ∧
    x.premise "the amount is included in the individual's total charitable gifts for the year that includes the time of the disposition" = true ∧
    x.candidate "Disposition of an option, inclusion: the amount by which the proceeds of disposition under paragraph (a) exceed the consideration, if any, paid by the donee for the option is included in the individual's total charitable gifts for the year that includes the time of the disposition. Typed: excess of optProceeds over optPaid." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_24_B, and_assoc]

end rule_ITA_118_1_24_B

namespace rule_ITA_118_1_25

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_25 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual making a gift" = true ∧
    x.premise "a qualified donee has issued to an individual a receipt referred to in subsection (2) in respect of a transfer of a property (the original property)" = true ∧
    x.premise "(a) the original property is later transferred to the individual, unless that later transfer is reasonable consideration or remuneration for property acquired by or services rendered to a person" = true ∧
    x.premise "(b) or any other property that may reasonably be considered compensation for or a substitute for, in whole or in part, the original property is later transferred to the individual (the carve-out of paragraph (a) does not apply to paragraph (b))" = true ∧
    x.defeats "118.1(26)" = false ∧
    x.candidate "Returned property, application: subsection (26) applies if a qualified donee has issued to an individual a receipt referred to in subsection (2) for a transfer of property (the original property) and a particular property that is (a) the original property (unless that later transfer is reasonable consideration or remuneration for property acquired by or services rendered to a person), or (b) any other property that may reasonably be considered compensation for or a substitute for, in whole or in part, the original property, is later transferred to the individual. The carve-out attaches to paragraph (a) only." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_25, and_assoc]

end rule_ITA_118_1_25

namespace rule_ITA_118_1_26

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_26 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual making a gift" = true ∧
    x.premise "subsection (26) applies under subsection (25)" = true ∧
    x.premise "(a) the individual is deemed not to have disposed of the original property at the time of that transfer nor to have made a gift, irrespective of whether the transfer was a gift" = true ∧
    x.premise "(b) if the particular property is identical to the original property, the particular property is deemed to be the original property" = true ∧
    x.premise "(c) if the particular property is not the original property, subparagraphs (c)(i) and (ii) apply (ITA-118.1-26-C1 and ITA-118.1-26-C2)" = true ∧
    x.candidate "Returned property: if this subsection applies (ITA-118.1-25), (a) irrespective of whether the transfer was a gift, the individual is deemed not to have disposed of the original property or made a gift; (b) if the particular property is identical to the original property it is deemed to be the original property; and (c) if it is not, (i) the individual is deemed to have disposed of the original property at the time of the return for proceeds equal to the greater of the two fair market values, ITA-118.1-26-C1, and (ii) the individual is deemed to have transferred a gift whose value is the amount, if any, by which the original property's value at the transfer exceeds the particular property's value when returned (floored at nil), ITA-118.1-26-C2." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_26, and_assoc]

end rule_ITA_118_1_26

namespace rule_ITA_118_1_26_C1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_26_C1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual making a gift" = true ∧
    x.premise "the particular property is not the original property" = true ∧
    x.premise "the proceeds of disposition are the greater of the fair market value of the particular property at the time it is transferred to the individual (fmvPart) and the fair market value of the original property at the time it was transferred to the donee (fmvOrig)" = true ∧
    x.candidate "Returned property, other property, proceeds: the individual is deemed to have disposed of the original property when the particular property is transferred, for proceeds equal to the greater of the fair market value of the particular property then (fmvPart) and the fair market value of the original property when it was transferred to the donee (fmvOrig)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_26_C1, and_assoc]

end rule_ITA_118_1_26_C1

namespace rule_ITA_118_1_26_C2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_26_C2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual making a gift" = true ∧
    x.premise "the transfer of the original property by the individual would be a gift if the section were read without reference to paragraph (a)" = true ∧
    x.premise "the individual is deemed to have transferred to the donee a property that is the subject of a gift" = true ∧
    x.premise "its fair market value is the excess of the original property's value at the time of that transfer (fmvOrig) over the particular property's value when it is transferred to the individual (fmvPart)" = true ∧
    x.candidate "Returned property, other property, remaining gift: if the original transfer would be a gift without paragraph (a), the individual is deemed to have transferred to the donee property that is the subject of a gift whose fair market value is the amount, if any, by which the fair market value of the original property (fmvOrig) exceeds that of the particular property (fmvPart) when it is transferred to the individual." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_26_C2, and_assoc]

end rule_ITA_118_1_26_C2

namespace rule_ITA_118_1_27

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_27 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the transferor of the property" = true ∧
    x.premise "subsection (26) applies in respect of a transfer of property to an individual" = true ∧
    x.premise "the property has a fair market value greater than $50" = true ∧
    x.premise "the information return contains prescribed information (not encoded) and is filed within 90 days after the day on which the property was transferred" = true ∧
    x.premise "a copy is provided to the individual" = true ∧
    x.performed "Information return: if subsection (26) applies to a transfer of property to an individual and the property has a fair market value greater than $50, the transferor must file an information return containing prescribed information with the Minister not later than 90 days after the day the property was transferred and provide a copy to the individual. The $50 is not a specified amount of s. 117.1(2)." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_27, and_assoc]

end rule_ITA_118_1_27

namespace rule_ITA_118_1_28

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_28 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister of National Revenue" = true ∧
    x.premise "subsection (26) applies in respect of a transfer of property to an individual" = true ∧
    x.premise "the reassessment can reasonably be regarded as relating to the transfer" = true ∧
    x.invoked "Reassessment: if subsection (26) applies to a transfer of property to an individual, the Minister may reassess a return of income of any person to the extent that it can reasonably be regarded as relating to the transfer." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_28, and_assoc]

end rule_ITA_118_1_28

namespace rule_ITA_118_1_29

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_29 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual making a gift" = true ∧
    x.premise "the gift is made before March 2025 and after the end of a taxation year of the individual that ended after November 14, 2024 and before 2025 (the donation year)" = true ∧
    x.premise "(a) a credit for the gift would be deductible under this section for the donation year if it were made immediately before the end of that year" = true ∧
    x.premise "(b) the individual claims the amount of the gift under subsection (3) for the donation year" = true ∧
    x.premise "(c) the gift was in the form of cash or was transferred by way of cheque, credit card, money order or electronic payment" = true ∧
    x.premise "(d) the gift was not made through a payroll deduction or, if the individual died after 2024, by the individual's will" = true ∧
    x.premise "the gift is deemed made in the donation year and not in the individual's 2025 taxation year" = true ∧
    x.candidate "2024 extension of time: for this section, a gift made by an individual before March 2025 and after the end of a taxation year that ended after November 14, 2024 and before 2025 (the donation year) is deemed made in the donation year and not in 2025 if (a) a credit for the gift would be deductible for the donation year if made immediately before its end, (b) the individual claims the gift under subsection (3) for the donation year, (c) the gift was cash or by cheque, credit card, money order or electronic payment, and (d) the gift was not made through a payroll deduction or, if the individual died after 2024, by will." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_1_29, and_assoc]

end rule_ITA_118_1_29

namespace rule_ITA_118_5_1_A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_5_1_A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual computing the tax payable under Part I for a taxation year" = true ∧
    x.premise "the individual was during the year a student enrolled at an educational institution in Canada that is (i) a university, college or other educational institution providing courses at a post-secondary school level, or (ii) certified by the Minister of Employment and Social Development to provide courses, other than for university credit, that furnish or improve skills in an occupation" = true ∧
    x.premise "A is the appropriate percentage for the year, taken at 14% (s. 248(1) with s. 117(2)(a))" = true ∧
    x.premise "tuitFees is the amount of the fees for the individual's tuition paid in respect of the year to the institution, except the fees in subparagraphs (ii.1) to (v)" = true ∧
    x.premise "(ii.1) and (ii.2): fees for courses not at the post-secondary level are excluded if the individual had not attained 16 before the end of the year or the enrolment cannot reasonably be regarded as providing occupational skills" = true ∧
    x.premise "(iii), (iii.1), (iv), (v): fees paid or reimbursed by the employer or under a government program, or paid as part of an allowance under 6(1)(b)(ix), without inclusion in income, are excluded" = true ∧
    x.premise "subject to subsection (1.1): fees to a particular institution count only if they exceed $100 in total" = true ∧
    x.premise "subject to subsection (1.2): reduced by the Canada training credit amount" = true ∧
    x.defeats "118.5(1.2)" = false ∧
    x.defeats "118.5(1.1)" = false ∧
    x.invoked "Tuition credit, Canadian institution: in computing tax payable under Part I, an individual who was during the year a student enrolled at an educational institution in Canada that is a university, college or other institution providing post-secondary courses, or certified by the Minister of Employment and Social Development to provide occupational-skills courses, may deduct the appropriate percentage (14%) of the fees for tuition paid in respect of the year, except to the extent they are (ii.1) paid to a post-secondary-type institution for courses not at the post-secondary level where the individual is under 16 or the enrolment is not to gain occupational skills, (ii.2) the same for a certified institution, (iii) paid or reimbursed by the employer and not in income, (iii.1) reimbursable under a labour-force-entry program, (iv) an allowance for the parent under subparagraph 6(1)(b)(ix), or (v) paid under an athlete-assistance program. Typed: 14% x tuitFees, the fees remaining after the exceptions, which are conditions: the spec has no per-fee model. Subject to subsections (1.1) and (1.2). The credit is the 14% of s. 117(2)(a), read as in ITA-118-1-A." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_5_1_A, and_assoc]

end rule_ITA_118_5_1_A

namespace rule_ITA_118_5_1_B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_5_1_B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual computing the tax payable under Part I for a taxation year" = true ∧
    x.premise "the individual was during the year a student in full-time attendance at a university outside Canada in a course leading to a degree" = true ∧
    x.premise "A is the appropriate percentage for the year, taken at 14% (s. 248(1) with s. 117(2)(a))" = true ∧
    x.premise "tuitFees is the fees for the individual's tuition paid in respect of the year to the university, except fees (i) for a course of less than three consecutive weeks in duration, (ii) paid by the employer to the extent not included in income, or (iii) paid by the employer of the individual's parent to the extent not included in the parent's income by reason of subparagraph 6(1)(b)(ix)" = true ∧
    x.premise "subject to subsection (1.2): reduced by the Canada training credit amount" = true ∧
    x.defeats "118.5(1.2)" = false ∧
    x.invoked "Tuition credit, university outside Canada: where the individual was during the year a student in full-time attendance at a university outside Canada in a course leading to a degree, the appropriate percentage (14%) of the fees for tuition paid in respect of the year to the university, except fees (i) for a course of less than three consecutive weeks, (ii) paid by the employer to the extent not in income, or (iii) paid by the employer of the individual's parent to the extent not in the parent's income by reason of 6(1)(b)(ix). Typed: 14% x tuitFees as in ITA-118.5-1-A. The $100 minimum of subsection (1.1) does not apply to this paragraph (it names paragraphs (1)(a) and (d))." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_5_1_B, and_assoc]

end rule_ITA_118_5_1_B

namespace rule_ITA_118_5_1_C

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_5_1_C x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual computing the tax payable under Part I for a taxation year" = true ∧
    x.premise "the individual resided throughout the year in Canada near the boundary between Canada and the United States" = true ∧
    x.premise "the individual was at any time in the year a student enrolled at an educational institution in the United States that is a university, college or other educational institution providing courses at a post-secondary school level, and commuted to it" = true ∧
    x.premise "the fees for tuition paid in respect of the year to the institution exceed $100" = true ∧
    x.premise "tuitFees is those fees, except fees paid on the individual's behalf by the employer and not included in income, or included in an allowance received by the parent and not in the parent's income by reason of subparagraph 6(1)(b)(ix)" = true ∧
    x.premise "A is the appropriate percentage for the year, taken at 14% (s. 248(1) with s. 117(2)(a))" = true ∧
    x.premise "subject to subsection (1.2): reduced by the Canada training credit amount" = true ∧
    x.defeats "118.5(1.2)" = false ∧
    x.invoked "Tuition credit, cross-border commuter: where the individual resided throughout the year in Canada near the Canada-United States boundary, was at any time in the year a student enrolled at a United States university, college or other post-secondary institution, and commuted to it, the appropriate percentage (14%) of the fees for tuition paid in respect of the year to the institution if those fees exceed $100, except fees paid by the employer and not in income, or in an allowance for the parent under 6(1)(b)(ix). Typed: 14% x tuitFees as in ITA-118.5-1-A. The $100 test is the condition of this paragraph and is not typed." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_5_1_C, and_assoc]

end rule_ITA_118_5_1_C

namespace rule_ITA_118_5_1_D

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_5_1_D x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual computing the tax payable under Part I for a taxation year" = true ∧
    x.premise "the individual has taken in the year an examination required to obtain a professional status recognised under a federal or provincial statute, or to be licensed or certified as a tradesperson" = true ∧
    x.premise "the status, licence or certification allows the individual to practise the profession or trade in Canada" = true ∧
    x.premise "examFees is the fees paid for the examination to an educational institution referred to in paragraph (a), a professional association, a provincial ministry or other similar institution, except fees paid on behalf of or reimbursed to the individual by the employer and not included in income, or fees reimbursable under a federal or provincial labour-force-entry program with the assistance not in income" = true ∧
    x.premise "A is the appropriate percentage for the year, taken at 14% (s. 248(1) with s. 117(2)(a))" = true ∧
    x.premise "subject to subsection (1.1): fees to a particular institution count only if they exceed $100 in total" = true ∧
    x.premise "subject to subsection (1.2): reduced by the Canada training credit amount" = true ∧
    x.defeats "118.5(1.2)" = false ∧
    x.defeats "118.5(1.1)" = false ∧
    x.invoked "Examination fees credit: where the individual has taken in the year an occupational, trade or professional examination required to obtain a professional status recognised under a federal or provincial statute, or to be licensed or certified as a tradesperson, that allows practice in Canada, the appropriate percentage (14%) of the fees paid for the examination to an educational institution referred to in paragraph (a), a professional association, a provincial ministry or similar institution, except fees paid or reimbursed by the employer and not in income, or reimbursable under a labour-force-entry program. Typed: 14% x examFees. Subject to subsections (1.1) and (1.2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_5_1_D, and_assoc]

end rule_ITA_118_5_1_D

namespace rule_ITA_118_5_1_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_5_1_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual claiming tuition or examination fees" = true ∧
    x.premise "the fees are described in paragraph (1)(a) or (d) and paid to a particular institution" = true ∧
    x.premise "the total of those fees paid to that institution in the year exceeds $100, otherwise no amount is deductible for them" = true ∧
    x.performed "Minimum amount: no amount may be deducted for a year under paragraph (1)(a) or (d) for fees paid to a particular institution unless the total of the fees described in those paragraphs paid to that institution in the year exceeds $100. The test is per institution over a variable set of fees and is a condition, not a typed expression. The $100 is not a specified amount of s. 117.1(2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_5_1_1, and_assoc]

end rule_ITA_118_5_1_1

namespace rule_ITA_118_5_1_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_5_1_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "A is the appropriate percentage for the year, taken at 14% (s. 248(1) with s. 117(2)(a))" = true ∧
    x.premise "B (input ctcDeemed) is the amount, if any, deemed to have been paid by the individual under subsection 122.91(1) in respect of the year" = true ∧
    x.premise "the amount deductible under subsection (1) is reduced by A x B" = true ∧
    x.candidate "Canada training credit reduction: the amount deductible for a year under subsection (1) is reduced by A x B, where A is the appropriate percentage (14%) and B is the amount, if any, deemed paid by the individual under subsection 122.91(1) for the year. The typed formula is the reduction (not the net credit), with B as the input ctcDeemed; subsection 122.91(1) is outside this block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_5_1_2, and_assoc]

end rule_ITA_118_5_1_2

namespace rule_ITA_118_5_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_5_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual deemed resident in Canada" = true ∧
    x.premise "the individual is deemed by section 250 to be resident in Canada throughout all or part of the taxation year" = true ∧
    x.premise "for the period when so deemed, paragraph (1)(a) is read without reference to the words in Canada" = true ∧
    x.defeats "118.5(1)(a)" = false ∧
    x.candidate "Deemed residents: where an individual is deemed by section 250 to be resident in Canada throughout all or part of a year, for the period of deemed residence paragraph (1)(a) is read without the words in Canada, so that an institution outside Canada may qualify. Section 250 is not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_5_2, and_assoc]

end rule_ITA_118_5_2

namespace rule_ITA_118_5_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_5_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the fees and charges are paid to an educational institution referred to in subparagraph 118.5(1)(a)(i) in respect of the individual's enrolment in a program at a post-secondary school level" = true ∧
    x.premise "(c) excluded to the extent levied in respect of a student association, property to be acquired by students, services not ordinarily provided at Canadian post-secondary institutions, the provision of financial assistance to students (except to the extent it would be included in income without subsection 56(3)), or the construction, renovation or maintenance of a building or facility (except one owned by the institution and used to provide post-secondary courses or services whose fees would be included)" = true ∧
    x.premise "(d) a fee not required to be paid by all full-time students (for a full-time student) or all part-time students (for a part-time student) is excluded to the extent the total of such fees for the year exceeds $250" = true ∧
    x.candidate "Ancillary fees: for this section fees for an individual's tuition include ancillary fees and charges paid (a) to a post-secondary educational institution and (b) in respect of enrolment in a program at the post-secondary level, but not (c) any fee to the extent levied for a student association, property to be acquired by students, services not ordinarily provided by Canadian post-secondary institutions, financial assistance to students (except where it would be taxable but for s. 56(3)), or a building or facility (except one owned by the institution and used for post-secondary courses or for services whose fees would be included), nor (d) any fee not required of all full-time (or all part-time) students, to the extent the total of those fees exceeds $250. The $250 is a total over a variable set of fees and is a condition, not typed." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_5_3, and_assoc]

end rule_ITA_118_5_3

namespace rule_ITA_118_5_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_5_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the fees and charges, other than those included by subsection (3), are paid to an educational institution referred to in subparagraph (1)(a)(i), a professional association, a provincial ministry or other similar institution in respect of an examination taken by the individual" = true ∧
    x.premise "excluded to the extent levied in respect of property to be acquired by the individual, financial assistance (except if it would be included in income without subsection 56(3)), or the construction, renovation or maintenance of a building or facility" = true ∧
    x.premise "a fee not required to be paid by all individuals taking the examination is excluded to the extent the total of such fees for the year exceeds $250" = true ∧
    x.candidate "Ancillary examination fees: for this section fees paid for an occupational, trade or professional examination include ancillary fees and charges (other than those in subsection (3)) paid to a post-secondary institution, professional association, provincial ministry or similar institution, but not a fee to the extent levied for property to be acquired by the individual, financial assistance (except as in (3)(c)(iv)), or a building or facility, nor a fee not required of all individuals taking the examination, to the extent the total for the year exceeds $250. The $250 is not typed." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_5_4, and_assoc]

end rule_ITA_118_5_4

namespace rule_ITA_118_6_1_DEI

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_6_1_DEI x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a)(i) an educational institution in Canada that is a university, college or other institution designated by the lieutenant governor in council of a province as a specified educational institution under the Canada Student Loans Act, by an appropriate authority under the Canada Student Financial Assistance Act, or for the purposes of the Quebec Act respecting financial assistance for education expenses" = true ∧
    x.premise "(a)(ii) an educational institution in Canada certified by the Minister of Employment and Social Development to provide courses, other than for university credit, that furnish or improve skills in an occupation" = true ∧
    x.premise "(b) a university outside Canada at which the individual referred to in the definition qualifying student was enrolled in a course, of not less than three consecutive weeks duration, leading to a degree" = true ∧
    x.premise "(c) if the individual resided throughout the year in Canada near the boundary between Canada and the United States, a United States university, college or other educational institution providing post-secondary courses to which the individual commuted (English text followed; the French adds that the individual commutes regularly between the residence and the institution, \"fasse régulièrement la navette\")" = true ∧
    x.candidate "Designated educational institution, for ss. 63 and 64 and Subdivision A of Division E: (a) an educational institution in Canada that is (i) a university, college or other educational institution designated by the lieutenant governor in council of a province under the Canada Student Loans Act, by an appropriate authority under the Canada Student Financial Assistance Act, or by the Minister of the Province of Quebec responsible for the administration of An Act respecting financial assistance for education expenses, or (ii) certified by the Minister of Employment and Social Development to provide occupational-skills courses; (b) a university outside Canada at which the individual was enrolled in a degree course of at least three consecutive weeks; or (c) for a cross-border commuter, a United States post-secondary institution to which the individual commuted (the French reads \"qu'il fasse régulièrement la navette entre sa résidence et cet établissement\", adding regularity and the link between the residence and the institution; the English text is followed and the divergence is recorded). Paragraph (b) uses the individual, and paragraph (c) the individual and the year, referred to in the definition qualifying student (ITA-118.6-1-QS, linked). The designations and certificates are external and not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_6_1_DEI, and_assoc]

end rule_ITA_118_6_1_DEI

namespace rule_ITA_118_6_1_QEP

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_6_1_QEP x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the program is of not less than three consecutive weeks duration and provides that each student spend not less than 10 hours per week on courses or work in the program" = true ∧
    x.premise "for a program at an institution described in the definition designated educational institution (other than under subparagraph (a)(ii)), it does not consist primarily of research, unless it leads to a college or Collège d'enseignement général et professionnel diploma or a bachelor, masters, doctoral or equivalent degree" = true ∧
    x.premise "in relation to a particular student, it does not include a program if the student receives from a person dealing at arm's length any allowance, benefit, grant or reimbursement for expenses in respect of the program, other than scholarships, fellowships, bursaries or achievement prizes, loan benefits under student loan acts, or amounts under programs in subparagraph 56(1)(r)(ii) or (iii), the Department of Employment and Social Development Act or a prescribed program" = true ∧
    x.candidate "Qualifying educational program: a program of not less than three consecutive weeks that requires each student to spend not less than 10 hours per week on courses or work in the program and, at a designated educational institution other than one certified under (a)(ii), is not primarily research (unless it leads to a college or CEGEP diploma or a degree), but which does not, for a student, include a program for which an arm's length person provides an allowance, benefit, grant or reimbursement other than a scholarship, fellowship, bursary or achievement prize, a student loan benefit, or an amount under a program in 56(1)(r)(ii) or (iii), a program under the Department of Employment and Social Development Act or a prescribed program." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_6_1_QEP, and_assoc]

end rule_ITA_118_6_1_QEP

namespace rule_ITA_118_6_1_QS

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_6_1_QS x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a)(i) in the month the individual is enrolled in a qualifying educational program as a full-time student at a designated educational institution" = true ∧
    x.premise "(a)(ii) or, if not (i), is enrolled at a designated educational institution in a specified educational program that provides that each student spend not less than 12 hours in the month on courses in the program" = true ∧
    x.premise "(b) if requested by the Minister, the individual proves the enrolment by filing a prescribed certificate issued by the institution" = true ∧
    x.premise "(c) for a program other than at the post-secondary level at an institution under paragraph (a)(i) of designated educational institution, or any program at an institution under (a)(ii), the individual has attained 16 before the end of the year and is enrolled to obtain or improve skills in an occupation" = true ∧
    x.premise "(d) for an institution under paragraph (c) of designated educational institution, the program is at the post-secondary level" = true ∧
    x.candidate "Qualifying student for a month in a year: an individual who (a) in the month (i) is enrolled in a qualifying educational program as a full-time student at a designated educational institution, or (ii) otherwise is enrolled at a designated educational institution in a specified educational program of at least 12 hours in the month on courses, (b) if requested by the Minister, proves the enrolment by a prescribed certificate from the institution, (c) for a program (other than post-secondary) at an institution under (a)(i) of the institution definition, or any program at an (a)(ii) institution, has attained 16 before the end of the year and is enrolled to obtain or improve occupational skills, and (d) for a United States institution, is enrolled in a post-secondary-level program. Full-time student is not defined in the Act's text here beyond this use and is not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_6_1_QS, and_assoc]

end rule_ITA_118_6_1_QS

namespace rule_ITA_118_6_1_SEP

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_6_1_SEP x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the program would be a qualifying educational program if the definition were read without reference to the words that each student taking the program spend not less than 10 hours per week on courses or work in the program" = true ∧
    x.candidate "Specified educational program: a program that would be a qualifying educational program if that definition were read without the words requiring each student to spend not less than 10 hours per week on courses or work in the program." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_6_1_SEP, and_assoc]

end rule_ITA_118_6_1_SEP

namespace rule_ITA_118_6_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_6_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual who is eligible for the disability tax credit or certified as unable to be a full-time student" = true ∧
    x.premise "an amount may be deducted under section 118.3 in respect of the individual for the year" = true ∧
    x.premise "or the individual has in the year a mental or physical impairment the effects of which have been certified in writing to be such that the individual cannot reasonably be expected to be enrolled as a full-time student while so impaired" = true ∧
    x.premise "the certificate is by a medical doctor, a nurse practitioner or, for an impairment of sight, an optometrist; of speech, a speech-language pathologist; of hearing, an audiologist; of feeding or dressing, an occupational therapist; of walking, an occupational therapist or physiotherapist; of mental functions, a psychologist" = true ∧
    x.premise "full-time student in subparagraph (a)(i) of the definition qualifying student is read as student" = true ∧
    x.defeats "118.6(1)" = false ∧
    x.candidate "Students eligible for the disability tax credit: for subparagraph (a)(i) of the definition qualifying student, full-time student is read as student if (a) an amount may be deducted under section 118.3 for the year in respect of the individual, or (b) the individual has in the year a mental or physical impairment certified in writing, as such that the individual cannot reasonably be expected to be a full-time student while impaired, by a medical doctor or nurse practitioner or, for the listed impairments, an optometrist, speech-language pathologist, audiologist, occupational therapist, physiotherapist or psychologist. The practitioner lists follow s. 118.4(2) and are conditions." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_6_3, and_assoc]

end rule_ITA_118_6_3

namespace rule_ITA_118_61_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_61_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "A (input unusedPrev) is the amount determined under this subsection at the end of the preceding taxation year" = true ∧
    x.premise "B (input tuitCredB) is the total of all amounts each of which may be deducted under section 118.5 for the year" = true ∧
    x.premise "C is the lesser of B and the amount that would be the individual's tax payable under Part I for the year if no amount were deductible under this Division, other than an amount deductible under section 118.61 and subsections 118(1) to (10) and sections 118.01 to 118.07, 118.3 and 118.7 (input taxLimit)" = true ∧
    x.premise "D (input carryUsed) is the amount that the individual may deduct under subsection (2) for the year" = true ∧
    x.premise "E (input tuitXfer) is the tuition tax credit transferred for the year by the individual to the individual's spouse, common-law partner, parent or grandparent (section 118.9, a named cross-block gap held by claim #60, not encoded)" = true ∧
    x.premise "the carry-forward across years is a recursion over the preceding year's result and is not typed" = true ∧
    x.candidate "Unused tuition, textbook and education tax credits at the end of a year: A + (B - C) - (D + E), where A is the amount at the end of the preceding year (the carry-forward, input unusedPrev), B is the total of the amounts deductible under s. 118.5 for the year (input tuitCredB), C is the lesser of B and the tax payable under Part I for the year if no amount were deductible under the Division other than under s. 118.61 and 118(1) to (10), 118.01 to 118.07, 118.3 and 118.7 (input taxLimit), D is the amount deductible under subsection (2) for the year (input carryUsed, see ITA-118.61-2) and E is the tuition tax credit transferred by the individual to a spouse, partner, parent or grandparent (input tuitXfer; the transfer is s. 118.9, held by claim #60, a named cross-block gap). The chain across years (A at the end of one year is the amount at the end of the previous year, back to 1998) is a recursion over a variable number of years: it is not typed, only one step is. The tax payable if no credits were deductible is s. 117 on taxable income plus other Part I items and is an input. Textbook and education amounts: ss. 118.6(2) and (2.1) are repealed (2016), so only the tuition credit feeds B here." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_61_1, and_assoc]

end rule_ITA_118_61_1

namespace rule_ITA_118_61_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_61_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual computing the tax payable under Part I for a taxation year" = true ∧
    x.premise "(a) unusedPrev is the amount determined under subsection (1) in respect of the individual at the end of the preceding taxation year" = true ∧
    x.premise "(b) taxLimit is the amount that would be the individual's tax payable under Part I for the year if no amount were deductible under this Division, other than an amount deductible under section 118.61 and subsections 118(1) to (10) and sections 118.01 to 118.07, 118.3 and 118.7" = true ∧
    x.premise "the deduction is the lesser of (a) and (b)" = true ∧
    x.invoked "Deduction of carry-forward: in computing tax payable under Part I for a year, the individual may deduct the lesser of (a) the amount determined under subsection (1) at the end of the preceding year (unusedPrev) and (b) the tax payable for the year if no amount were deductible under the Division, other than under s. 118.61 and 118(1) to (10), 118.01 to 118.07, 118.3 and 118.7 (taxLimit). The input taxLimit is the tax before the credits named and is not computed here; there is no limit on how many years the amount may be carried." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_61_2, and_assoc]

end rule_ITA_118_61_2

namespace rule_ITA_118_61_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_61_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the appropriate percentage for the taxation year is different from the appropriate percentage for the preceding taxation year" = true ∧
    x.premise "apRatio is A/B, A being the appropriate percentage for the current year and B that for the preceding year (input, because Expr cannot divide by a variable)" = true ∧
    x.premise "unusedRaw is C: the individual's unused tuition, textbook and education tax credits at the end of the preceding year if the section were read without reference to this subsection" = true ∧
    x.premise "the amount at the end of the preceding year is deemed to be A/B x C for the purpose of subsection (2)" = true ∧
    x.candidate "Change of appropriate percentage: for the deduction under subsection (2), where the appropriate percentage for the year differs from that for the preceding year, the unused credits at the end of the preceding year are deemed to be A/B x C, where A is the appropriate percentage for the current year, B that for the preceding year and C the amount at the end of the preceding year without this subsection. Expr has no division by a variable, so the ratio A/B is the input apRatio, as cpiFactor is for s. 117.1, and C is the input unusedRaw." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_61_4, and_assoc]

end rule_ITA_118_61_4

namespace rule_ITA_118_62

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_62 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual computing the tax payable under Part I for a taxation year" = true ∧
    x.premise "A is the appropriate percentage for the year, taken at 14% (s. 248(1) with s. 117(2)(a))" = true ∧
    x.premise "loanInt is B: the total of the amounts, other than any paid on account of or in satisfaction of a judgement, of interest paid in the year or in any of the five preceding taxation years that are after 1997, to the extent not included in computing a deduction under this section for any other year" = true ∧
    x.premise "the interest is paid by the individual or a person related to the individual (section 251, not encoded) on a loan or other amount owing by the individual under the Canada Student Loans Act, the Canada Student Financial Assistance Act, the Apprentice Loans Act or a provincial law governing financial assistance to students at the post-secondary school level" = true ∧
    x.premise "aggregation over payments and the six years is not typed" = true ∧
    x.invoked "Credit for interest on student loan: for computing tax payable under Part I, the individual may deduct A x B, where A is the appropriate percentage (14%) and B is the total of the interest (other than amounts paid on a judgement) paid in the year, or in any of the five preceding years after 1997 to the extent not included in a deduction under this section for any other year, by the individual or a related person on a loan under the Canada Student Loans Act, the Canada Student Financial Assistance Act, the Apprentice Loans Act or a provincial student financial assistance law at the post-secondary level. The typed formula takes B as the input loanInt. B is an aggregation over a set of payments and over up to six years with a per-year used-up state, which the spec cannot express; it is not typed. The five-year carry is not a rule the formula checks." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_62, and_assoc]

end rule_ITA_118_62

namespace rule_ITA_118_91

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_91 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual who is resident in Canada for part of a taxation year and non-resident for another part" = true ∧
    x.premise "the individual is resident in Canada throughout part of the taxation year" = true ∧
    x.premise "throughout another part of the year the individual is non-resident" = true ∧
    x.premise "the purpose is computing the individual's tax payable under Part I for the year" = true ∧
    x.candidate "Part-year residents: where an individual is resident in Canada throughout part of a taxation year and non-resident throughout another part, then, notwithstanding ss. 118 to 118.9 and for computing tax payable under Part I, paragraphs (a) and (b) fix the amounts deductible (ITA-118.91-A, ITA-118.91-B1, ITA-118.91-B2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_91, and_assoc]

end rule_ITA_118_91

namespace rule_ITA_118_91_A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_91_A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual who is resident in Canada for part of a taxation year and non-resident for another part" = true ∧
    x.premise "the amount deductible for the year under each such provision (ss. 118 to 118.9)" = true ∧
    x.premise "in respect of the part of the year that is not included in the period or periods referred to in paragraph 118.91(b)" = true ∧
    x.premise "computed as though that part were the whole taxation year" = true ∧
    x.candidate "Part not in the period or periods of paragraph (b): the amount deductible under each provision in respect of the part of the year that is not included in the period or periods referred to in paragraph (b) is computed as though that part were the whole taxation year. The period split (days, apportionment) is not typed: the spec has no calendar or time model." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_91_A, and_assoc]

end rule_ITA_118_91_A

namespace rule_ITA_118_91_B1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_91_B1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual who is resident in Canada for part of a taxation year and non-resident for another part" = true ∧
    x.premise "the individual is resident in Canada throughout part of the year and non-resident throughout another part" = true ∧
    x.premise "the deduction is one permitted under subsections 118(3) and (10) or sections 118.01 to 118.2, 118.5, 118.62 or 118.7" = true ∧
    x.premise "only so much as can reasonably be considered wholly applicable to the period or periods in the year throughout which the individual is resident in Canada" = true ∧
    x.premise "computed as though that period or those periods were the whole taxation year" = true ∧
    x.premise "partAmt is the amount wholly applicable to the resident period or periods, computed as for the whole year" = true ∧
    x.premise "fullAmt is the amount that would have been deductible under that provision had the individual been resident in Canada throughout the year (the closing words of s. 118.91 govern paragraph (b)(i) as well as (b)(ii))" = true ∧
    x.premise "the amount deductible under each such provision does not exceed fullAmt" = true ∧
    x.defeats "118(10)" = false ∧
    x.defeats "118.62" = false ∧
    x.defeats "118.5(1)(a)" = false ∧
    x.defeats "118.5(1)(b)" = false ∧
    x.defeats "118.5(1)(c)" = false ∧
    x.defeats "118.5(1)(d)" = false ∧
    x.defeats "sections 118.01 to 118.2, 118.5 and 118.7 and subsection 118(3)" = false ∧
    x.performed "Deductions wholly applicable to the resident period: the individual is allowed only such of the deductions under ss. 118(3) and (10) and 118.01 to 118.2, 118.5, 118.62 and 118.7 as can reasonably be considered wholly applicable to the period or periods of residence, computed as though that period or those periods were the whole year, and (the closing words of s. 118.91 are flush text after paragraph (b), so they govern this subparagraph too) the amount deductible for the year under each such provision shall not exceed the amount that would have been deductible under that provision had the individual been resident in Canada throughout the year. The typed formula is that cap: the lesser of partAmt (the part wholly applicable, computed as for the whole year) and fullAmt (the amount if resident throughout). Which deductions are wholly applicable is a judgment on the facts and is not typed. Ss. 118(3), 118.01 and 118.7 are held by claim #60." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_91_B1, and_assoc]

end rule_ITA_118_91_B1

namespace rule_ITA_118_91_B2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_91_B2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual who is resident in Canada for part of a taxation year and non-resident for another part" = true ∧
    x.premise "the deduction is one permitted under section 118 (other than subsections 118(3) and (10)), 118.3, 118.8 or 118.9" = true ∧
    x.premise "only such part as can reasonably be considered applicable to the period or periods in the year throughout which the individual is resident in Canada, computed as though that period or those periods were the whole taxation year" = true ∧
    x.premise "partAmt is that part" = true ∧
    x.premise "fullAmt is the amount that would have been deductible had the individual been resident in Canada throughout the year" = true ∧
    x.premise "the amount deductible does not exceed fullAmt" = true ∧
    x.defeats "118(10)" = false ∧
    x.defeats "118.3(1)" = false ∧
    x.defeats "118.3(2)" = false ∧
    x.defeats "sections 118 (other than 118(3) and (10)), 118.3, 118.8 and 118.9" = false ∧
    x.performed "Deductions applicable in part: the individual is allowed only such part of the deductions under s. 118 (other than 118(3) and (10)), 118.3, 118.8 and 118.9 as can reasonably be considered applicable to the period or periods of residence, computed as though that period or those periods were the whole year, and the amount deductible shall not exceed the amount that would have been deductible had the individual been resident throughout the year. The typed formula is that cap: the lesser of partAmt (the part reasonably applicable, computed as for the whole year) and fullAmt (the amount if resident throughout). What part is reasonably applicable is not typed. Ss. 118.8 and 118.9 are held by claim #60." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_91_B2, and_assoc]

end rule_ITA_118_91_B2

namespace rule_ITA_118_92

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_92 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual computing tax payable under Part I" = true ∧
    x.premise "1. subsections 118(1) and (2)" = true ∧
    x.premise "2. section 118.7" = true ∧
    x.premise "3. subsections 118(3) and (10)" = true ∧
    x.premise "4. section 118.01" = true ∧
    x.premise "5. section 118.02" = true ∧
    x.premise "6. section 118.04" = true ∧
    x.premise "7. section 118.041" = true ∧
    x.premise "8. section 118.05" = true ∧
    x.premise "9. section 118.06" = true ∧
    x.premise "10. section 118.07" = true ∧
    x.premise "11. section 118.3" = true ∧
    x.premise "12. section 118.61" = true ∧
    x.premise "13. section 118.5" = true ∧
    x.premise "14. section 118.9" = true ∧
    x.premise "15. section 118.8" = true ∧
    x.premise "16. section 118.2" = true ∧
    x.premise "17. section 118.1" = true ∧
    x.premise "18. section 118.62" = true ∧
    x.premise "19. section 121" = true ∧
    x.candidate "Ordering of credits: in computing an individual's tax payable under Part I, the provisions are applied in this order: 118(1) and (2); 118.7; 118(3) and (10); 118.01; 118.02; 118.04; 118.041; 118.05; 118.06; 118.07; 118.3; 118.61; 118.5; 118.9; 118.8; 118.2; 118.1; 118.62; 121. The order is carried as the ordered list of conditions below (one entry per step). The spec has no sequencing machinery: no rule's formula reads the result of the one before it, and where one credit is limited by tax payable after earlier ones (ITA-118.61-2 taxLimit) the typed formulas take that figure as an input. Section 121 (dividend tax credit) is outside the block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_92, and_assoc]

end rule_ITA_118_92

namespace rule_ITA_118_93

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_93 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer who files a separate return under subsection 70(2), 104(23) or 150(4) and another return for the same calendar year" = true ∧
    x.premise "a separate return of income is filed with respect to the taxpayer under subsection 70(2), 104(23) or 150(4) for a particular period" = true ∧
    x.premise "another return of income under Part I is filed with respect to the taxpayer for a period ending in the calendar year in which the particular period ends" = true ∧
    x.premise "sepClaimed is the total of all deductions claimed in all those returns under subsections 118(3) and (10) and sections 118.01 to 118.7 and 118.9" = true ∧
    x.premise "sepLimit is the total that could be deducted under those provisions for the year if no separate returns were filed" = true ∧
    x.premise "the total claimed does not exceed sepLimit" = true ∧
    x.performed "Credits in separate returns: where a separate return is filed for a taxpayer under 70(2), 104(23) or 150(4) for a period and another return under Part I is filed for a period ending in the calendar year in which that period ends, the total of all deductions claimed in all those returns under 118(3) and (10) and ss. 118.01 to 118.7 and 118.9 shall not exceed the total that could be deducted for the year if no separate returns were filed. The typed formula is that cap: the lesser of sepClaimed (the total claimed in all the returns) and sepLimit (the total deductible if there were no separate returns). The allocation between the returns is not typed." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_93, and_assoc]

end rule_ITA_118_93

namespace rule_ITA_118_94

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_94 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual who at no time in a taxation year is resident in Canada" = true ∧
    x.premise "the individual at no time in the taxation year is resident in Canada" = true ∧
    x.premise "the credits do not apply unless all or substantially all of the individual's income for the year is included in computing the individual's taxable income earned in Canada for the year" = true ∧
    x.premise "the sections that do not apply: 118 to 118.07, 118.2, subsections 118.3(2) and (3), and 118.8 and 118.9" = true ∧
    x.defeats "118(10)" = false ∧
    x.defeats "118(11)" = false ∧
    x.defeats "118.3(2)" = false ∧
    x.defeats "118.3(3)" = false ∧
    x.defeats "sections 118 to 118.07 and 118.2" = false ∧
    x.defeats "sections 118.8 and 118.9" = false ∧
    x.candidate "Non-residents: ss. 118 to 118.07 and 118.2, subsections 118.3(2) and (3) and ss. 118.8 and 118.9 do not apply in computing tax payable under Part I for a year by an individual who at no time in the year is resident in Canada, unless all or substantially all of the individual's income for the year is included in computing taxable income earned in Canada for the year. The test of all or substantially all is a judgment on the facts and is not typed; taxable income earned in Canada (s. 115) is not encoded. Resolved edges name only 118(10), 118(11), 118.3(2) and 118.3(3); every other provision of the named sections is covered by the range edge." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_94, and_assoc]

end rule_ITA_118_94

namespace rule_ITA_118_95

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_95 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual who becomes bankrupt in a calendar year" = true ∧
    x.premise "the purpose is computing the individual's tax payable under Part I for a taxation year" = true ∧
    x.premise "the taxation year ends in a calendar year in which the individual becomes bankrupt" = true ∧
    x.candidate "Year of bankruptcy: notwithstanding ss. 118 to 118.9, for computing tax payable under Part I for a taxation year that ends in a calendar year in which the individual becomes bankrupt, paragraphs (a) and (b) fix what is allowed (ITA-118.95-A, ITA-118.95-B)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_95, and_assoc]

end rule_ITA_118_95

namespace rule_ITA_118_95_A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_95_A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual who becomes bankrupt in a calendar year" = true ∧
    x.premise "the individual is entitled to the deduction under subsections 118(3) and (10) or sections 118.01 to 118.2, 118.5, 118.62 or 118.7" = true ∧
    x.premise "only so much as can reasonably be considered wholly applicable to the taxation year" = true ∧
    x.premise "bkTotal is the total of the amounts so deductible for all taxation years of the individual in the calendar year" = true ∧
    x.premise "noBkAmt is the amount that would have been deductible under that provision in respect of the calendar year had the individual not become bankrupt (the closing words of s. 118.95 govern paragraph (a) as well as (b))" = true ∧
    x.premise "the total does not exceed noBkAmt" = true ∧
    x.defeats "118(10)" = false ∧
    x.defeats "118.62" = false ∧
    x.defeats "118.5(1)(a)" = false ∧
    x.defeats "118.5(1)(b)" = false ∧
    x.defeats "118.5(1)(c)" = false ∧
    x.defeats "118.5(1)(d)" = false ∧
    x.defeats "sections 118.01 to 118.2, 118.5 and 118.7 and subsection 118(3)" = false ∧
    x.performed "Deductions wholly applicable to the year: the individual is allowed only such of the deductions under ss. 118(3) and (10) and 118.01 to 118.2, 118.5, 118.62 and 118.7 as can reasonably be considered wholly applicable to the taxation year, and (the closing words of s. 118.95 are flush text after paragraph (b), so they govern this paragraph too) the total of the amounts so deductible for all the individual's taxation years in the calendar year under any of those provisions shall not exceed the amount that would have been deductible under that provision for the calendar year had the individual not become bankrupt. The typed formula is that cap: the lesser of bkTotal and noBkAmt. Which are wholly applicable is a judgment on the facts and is not typed. Ss. 118(3), 118.01 and 118.7 are held by claim #60." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_95_A, and_assoc]

end rule_ITA_118_95_A

namespace rule_ITA_118_95_B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.NonRefundableCredits.rule_ITA_118_95_B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual who becomes bankrupt in a calendar year" = true ∧
    x.premise "the individual is entitled to the deduction under section 118 (other than subsections 118(3) and (10)), 118.3, 118.8 or 118.9" = true ∧
    x.premise "only such part as can reasonably be considered applicable to the taxation year" = true ∧
    x.premise "bkTotal is the total of the amounts so deductible for all taxation years of the individual in the calendar year" = true ∧
    x.premise "noBkAmt is the amount that would have been deductible in respect of the calendar year had the individual not become bankrupt" = true ∧
    x.premise "the total does not exceed noBkAmt" = true ∧
    x.defeats "118(10)" = false ∧
    x.defeats "118.3(1)" = false ∧
    x.defeats "118.3(2)" = false ∧
    x.defeats "sections 118 (other than 118(3) and (10)), 118.3, 118.8 and 118.9" = false ∧
    x.performed "Deductions applicable in part: the individual is allowed only such part of the deductions under s. 118 (other than 118(3) and (10)), 118.3, 118.8 and 118.9 as can reasonably be considered applicable to the taxation year, except that the total of the amounts so deductible for all the individual's taxation years in the calendar year shall not exceed the amount that would have been deductible for the calendar year had the individual not become bankrupt. The typed formula is that cap: the lesser of bkTotal (the total so deductible over all the year's taxation years) and noBkAmt (the amount had there been no bankruptcy). Ss. 118.8 and 118.9 are held by claim #60." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.NonRefundableCredits.rule_ITA_118_95_B, and_assoc]

end rule_ITA_118_95_B

end CaLaw.Semantics.NextOtherNonRefundableCredits
