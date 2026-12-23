import CaLaw.Rules.International
import CaLaw.Semantics.NextOther

namespace CaLaw.Semantics.NextOtherInternational
open CaLaw.Semantics.NextOther CaLaw.Rules
set_option maxRecDepth 8192
set_option maxHeartbeats 1000000

namespace rule_ITA_212_1

abbrev CaseFacts := Findings (IntlCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.International.rule_ITA_212_1.intlCond.any (evalIntlCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.International.rule_ITA_212_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "every non-resident person receiving specified Canadian-source passive amounts" = true ∧
    x.premise "Payee is a non-resident person" = true ∧
    x.premise "Payer is a person resident in Canada (or deemed resident under Part XIII, e.g. ss. 212(13.1)/(13.2))" = true ∧
    x.premise "Payment falls within an enumerated paragraph of subsection 212(1) and is not excluded by an internal carve-out (e.g. fully exempt arm's length interest)" = true ∧
    x.defeats "212(5)" = false ∧
    x.performed "Every non-resident person shall pay a Part XIII income tax of 25% on every amount that a person resident in Canada pays or credits (or is deemed by Part I to pay or credit) to the non-resident as, on account or in lieu of payment of, or in satisfaction of: (a) management or administration fees, (b) non-arm's length (non-fully-exempt) or participating debt interest, (c) estate or trust income, (d) rents, royalties, or similar payments, and enumerated retirement/benefit payments (including pensions, RRSPs, RRIFs). Typed formula computes 25% x amount. Bilateral tax treaty reductions, detailed paragraph carve-outs, and 'can reasonably be considered' standards are named gaps (partial coverage; prose conditions marked debt)." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.International.rule_ITA_212_1, and_assoc]

end rule_ITA_212_1

namespace rule_ITA_212_2

abbrev CaseFacts := Findings (IntlCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.International.rule_ITA_212_2.intlCond.any (evalIntlCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.International.rule_ITA_212_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "every non-resident person receiving dividends from a Canadian resident corporation" = true ∧
    x.premise "Payee is a non-resident person" = true ∧
    x.premise "Payer is a corporation resident in Canada" = true ∧
    x.premise "Amount is a taxable dividend (excluding capital gains dividends under ss. 130.1(4), 131(1), 133(7.1)) or a capital dividend" = true ∧
    x.performed "Every non-resident person shall pay a Part XIII income tax of 25% on every amount that a corporation resident in Canada pays or credits (or is deemed by Part I or Part XIV to pay or credit) to the non-resident as (a) a taxable dividend (other than a capital gains dividend under ss. 130.1(4), 131(1), or 133(7.1)) or (b) a capital dividend. Typed formula computes 25% x dividend. Bilateral tax treaty rate reductions and external capital gains dividend definitions are named gaps (prose conditions marked debt)." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.International.rule_ITA_212_2, and_assoc]

end rule_ITA_212_2

namespace rule_ITA_212_5

abbrev CaseFacts := Findings (IntlCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.International.rule_ITA_212_5.intlCond.any (evalIntlCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.International.rule_ITA_212_5 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "every non-resident person paid for Canadian motion picture film or video rights" = true ∧
    x.premise "Payee is a non-resident person" = true ∧
    x.premise "Payer is a person resident in Canada (or deemed resident by Part I or Part XIII)" = true ∧
    x.premise "Payment is for a right in or to use a motion picture film or television film/video (excluding Canadian news programs) used or reproduced in Canada" = true ∧
    x.premise "Applies only to the extent that the amount relates to that Canadian use or reproduction" = true ∧
    x.performed "Every non-resident person shall pay a Part XIII income tax of 25% on every amount paid or credited (or deemed by Part I) by a Canadian resident for a right in or to the use of (a) a motion picture film or (b) a film, video tape, or other means of reproduction for television (other than solely as part of a news program produced in Canada) that has been or is to be used or reproduced in Canada, to the extent the amount relates to that Canadian use or reproduction. Typed formula computes 25% x amount (prose conditions marked debt)." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.International.rule_ITA_212_5, and_assoc]

end rule_ITA_212_5

namespace rule_ITA_212_5_1

abbrev CaseFacts := Findings (IntlCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.International.rule_ITA_212_5_1.intlCond.any (evalIntlCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.International.rule_ITA_212_5_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a non-resident individual actor or related corporation providing acting services in Canada" = true ∧
    x.premise "Person is a non-resident individual actor or a corporation related to that actor" = true ∧
    x.premise "Amount is paid, credited, or provided as a benefit for acting services in Canada in a film or video production" = true ∧
    x.performed "Notwithstanding any regulation made under paragraph 214(13)(c) (named gap), every non-resident individual who is an actor, or corporation related to such an individual, shall pay an income tax of 23% on every amount paid, credited, or provided as a benefit for the provision in Canada of the actor's acting services in a film or video production. Typed formula computes 23% x amount (prose conditions marked debt)." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.International.rule_ITA_212_5_1, and_assoc]

end rule_ITA_212_5_1

namespace rule_ITA_212_13_1

abbrev CaseFacts := Findings (IntlCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.International.rule_ITA_212_13_1.intlCond.any (evalIntlCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.International.rule_ITA_212_13_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Applies for Part XIII other than section 216" = true ∧
    x.defeats "216(1)" = false ∧
    x.candidate "For Part XIII (other than section 216): (a) where a partnership pays or credits an amount to a non-resident, it is deemed a person resident in Canada for the portion deductible (or deductible but for s. 21) in computing Canadian-source partnership income/loss under paras. 96(1)(f)-(g); (a.1) a partnership paying a s. 212(5.1) acting amount is deemed a person; and (b) where a Canadian resident pays or credits an amount to a partnership other than a Canadian partnership (s. 102, named gap), the partnership is deemed a non-resident person (prose conditions marked debt)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.International.rule_ITA_212_13_1, and_assoc]

end rule_ITA_212_13_1

namespace rule_ITA_212_13_2

abbrev CaseFacts := Findings (IntlCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.International.rule_ITA_212_13_2.intlCond.any (evalIntlCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.International.rule_ITA_212_13_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Payer is a non-resident paying another non-resident or non-Canadian partnership" = true ∧
    x.premise "Amount is not governed by subsection 212(13)" = true ∧
    x.premise "Portion is deductible in computing Canadian taxable income from non-treaty-protected sources or s. 216 Part I income" = true ∧
    x.defeats "212(13)" = false ∧
    x.candidate "For Part XIII, if a non-resident pays or credits an amount (other than an amount to which s. 212(13) applies, named gap) to another non-resident or non-Canadian partnership, the payer is deemed a person resident in Canada for the portion deductible in computing (a) its taxable income earned in Canada from a non-treaty-protected business or property or (b) its Part I income under section 216 (prose conditions marked debt)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.International.rule_ITA_212_13_2, and_assoc]

end rule_ITA_212_13_2

namespace rule_ITA_212_1_1

abbrev CaseFacts := Findings (IntlCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.International.rule_ITA_212_1_1.intlCond.any (evalIntlCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.International.rule_ITA_212_1_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Non-resident disposes of shares of a Canadian resident subject corporation to a Canadian resident purchaser corporation" = true ∧
    x.premise "Non-resident does not deal at arm's length with purchaser (ignoring para. 251(5)(b) rights)" = true ∧
    x.premise "Subject corporation is connected with purchaser immediately after disposition (under modified s. 186(4) without s. 186(6))" = true ∧
    x.defeats "212.1(1.1)" = false ∧
    x.candidate "Application gate for cross-border surplus stripping under subsection 212.1(1.1): subsection (1.1) applies if a non-resident disposes of shares of a Canadian resident corporation ('subject corporation') to another Canadian resident corporation ('purchaser corporation') with which the non-resident does not deal at arm's length (other than because of a para. 251(5)(b) right) and, immediately after the disposition, the subject corporation is connected with the purchaser corporation under modified s. 186(4) (reading s. 186 without s. 186(6)). Arm's length (s. 251) and s. 186(4) are named gaps (prose conditions marked debt)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.International.rule_ITA_212_1_1, and_assoc]

end rule_ITA_212_1_1

namespace rule_ITA_212_1_1_1

abbrev CaseFacts := Findings (IntlCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.International.rule_ITA_212_1_1_1.intlCond.any (evalIntlCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.International.rule_ITA_212_1_1_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Subsection 212.1(1) applies" = true ∧
    x.candidate "Where subsection 212.1(1) applies: (a) the amount, if any, by which the FMV of non-share consideration received by the non-resident from the purchaser corporation exceeds the paid-up capital (PUC) of the subject shares immediately before disposition is deemed for the Act to be a dividend paid to the non-resident (by the subject corporation if purchaser controlled the non-resident, otherwise by purchaser), triggering Part XIII tax under s. 212(2); and (b) purchaser share PUC is reduced under paragraph (b) (prose formula debt). Typed formula computes para (a) deemed dividend: excess(nonShareFmv, subjectPuc) (prose conditions marked debt)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.International.rule_ITA_212_1_1_1, and_assoc]

end rule_ITA_212_1_1_1

namespace rule_ITA_214_1

abbrev CaseFacts := Findings (IntlCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.International.rule_ITA_214_1.intlCond.any (evalIntlCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.International.rule_ITA_214_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a non-resident person liable for Part XIII tax under section 212" = true ∧
    x.premise "Tax is payable under section 212" = true ∧
    x.performed "The tax payable under section 212 is payable on the gross amounts described therein without any deduction from those amounts whatever." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.International.rule_ITA_214_1, and_assoc]

end rule_ITA_214_1

namespace rule_ITA_214_3

abbrev CaseFacts := Findings (IntlCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.International.rule_ITA_214_3.intlCond.any (evalIntlCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.International.rule_ITA_214_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Part I would require inclusion of the amount if Part I applied" = true ∧
    x.candidate "Deemed Part XIII payments: for Part XIII, amounts that would be included in income if Part I applied under s. 15 or s. 56(2) (shareholder benefits/loans) are deemed paid as a dividend from a Canadian resident corporation; and specified inclusions under paras. (b)-(l) (including ss. 56(1)(f)/(y), 146(8.1)-(12) RRSP, 147 DPSP, 130.1(2), and the 90-day timing rule in subpara. (f)(i)(B)) are carried in summary only as partial coverage (named gaps; prose conditions marked debt)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.International.rule_ITA_214_3, and_assoc]

end rule_ITA_214_3

namespace rule_ITA_215_1

abbrev CaseFacts := Findings (IntlCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.International.rule_ITA_215_1.intlCond.any (evalIntlCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.International.rule_ITA_215_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person paying, crediting, or providing an amount subject to Part XIII tax" = true ∧
    x.premise "Payer pays, credits, or provides an amount subject to Part XIII tax (ignoring subpara. 94(3)(a)(viii) and s. 216.1(1))" = true ∧
    x.performed "When a person pays, credits, or provides (or is deemed to pay, credit, or provide) an amount on which Part XIII tax is payable (or would be payable reading the Act without subpara. 94(3)(a)(viii) and s. 216.1(1), named gaps), the payer shall, notwithstanding any agreement or law to the contrary, deduct or withhold the tax, forthwith remit it to the Receiver General on behalf of the non-resident, and submit a prescribed-form statement. 'Forthwith' and 'prescribed form' are named gaps (prose conditions marked debt)." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.International.rule_ITA_215_1, and_assoc]

end rule_ITA_215_1

namespace rule_ITA_215_6A

abbrev CaseFacts := Findings (IntlCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.International.rule_ITA_215_6A.intlCond.any (evalIntlCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.International.rule_ITA_215_6A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person who failed to deduct or withhold an amount required by section 215" = true ∧
    x.premise "Person failed to deduct or withhold an amount required by section 215 from an amount paid or credited (or deemed paid or credited) to a non-resident person" = true ∧
    x.performed "Where a person has failed to deduct or withhold any amount as required by section 215 from an amount paid or credited (or deemed paid or credited) to a non-resident person, that person is liable to pay as Part XIII tax on behalf of the non-resident person the whole of the amount that should have been deducted or withheld (prose conditions marked debt)." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.International.rule_ITA_215_6A, and_assoc]

end rule_ITA_215_6A

namespace rule_ITA_215_6B

abbrev CaseFacts := Findings (IntlCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.International.rule_ITA_215_6B.intlCond.any (evalIntlCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.International.rule_ITA_215_6B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person who failed to deduct or withhold under section 215 and paid Part XIII tax on behalf of the non-resident person" = true ∧
    x.premise "Person failed to deduct or withhold an amount required by section 215 from an amount paid or credited (or deemed paid or credited) to a non-resident person" = true ∧
    x.premise "Person paid an amount as Part XIII tax on behalf of the non-resident person" = true ∧
    x.premise "Recovery is limited to any amount paid by that person as Part XIII tax on behalf of the non-resident person" = true ∧
    x.invoked "Where a person liable under subsection 215(6) has paid Part XIII tax on behalf of the non-resident person, that person is entitled to deduct or withhold from any amount paid or credited by that person to the non-resident person, or otherwise recover from the non-resident person, any amount paid by that person as Part XIII tax on behalf thereof (prose conditions marked debt)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.International.rule_ITA_215_6B, and_assoc]

end rule_ITA_215_6B

namespace rule_ITA_216_1

abbrev CaseFacts := Findings (IntlCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.International.rule_ITA_216_1.intlCond.any (evalIntlCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.International.rule_ITA_216_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a non-resident person receiving Canadian real property rent or timber royalties" = true ∧
    x.premise "Non-resident received Canadian real/immovable property rent or timber royalty during the taxation year" = true ∧
    x.premise "Part I return in prescribed form is filed within 2 years after year-end (or 6 months if a s. 216(4) undertaking was filed)" = true ∧
    x.defeats "212(1)" = false ∧
    x.defeats "liability of the non-resident person for tax otherwise payable under Part I" = false ∧
    x.invoked "A non-resident who receives rent on real/immovable property in Canada or a timber royalty (directly or via a partnership) may, within 2 years after year-end (or within 6 months if a s. 216(4) undertaking was filed), file a Part I return in prescribed form and — without affecting liability for tax otherwise payable under Part I (saving) — pay Part I tax on net Canadian rental/timber income in lieu of Part XIII gross tax, as though resident in Canada with only that income and no taxable-income deductions. 'Prescribed form', s. 216(4) undertaking, and paras. (d)-(e) are named gaps (prose conditions marked debt)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.International.rule_ITA_216_1, and_assoc]

end rule_ITA_216_1

namespace rule_ITA_217_2

abbrev CaseFacts := Findings (IntlCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.International.rule_ITA_217_2.intlCond.any (evalIntlCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.International.rule_ITA_217_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a non-resident person receiving Canadian pension/retirement benefits" = true ∧
    x.premise "Non-resident files a Part I return within 6 months after year-end" = true ∧
    x.premise "Non-resident elects in the return to have section 217 apply" = true ∧
    x.defeats "212(1)" = false ∧
    x.candidate "No Part XIII tax is payable in respect of a non-resident person's Canadian benefits (defined in s. 217(1), named gap) for a taxation year if the person (a) files a Part I return within 6 months after year-end and (b) elects in the return to have section 217 apply (prose conditions marked debt)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.International.rule_ITA_217_2, and_assoc]

end rule_ITA_217_2

namespace rule_ITA_218_3_2A

abbrev CaseFacts := Findings (IntlCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.International.rule_ITA_218_3_2A.intlCond.any (evalIntlCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.International.rule_ITA_218_3_2A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Payer pays or credits an amount as, on account of, in lieu of payment of or in satisfaction of an assessable distribution to a non-resident investor holding a Canadian property mutual fund investment" = true ∧
    x.defeats "150" = false ∧
    x.candidate "Part XIII.2 deemed disposition: if at any time a payer pays or credits an amount as, on account of, in lieu of payment of or in satisfaction of an assessable distribution to a non-resident investor holding a Canadian property mutual fund investment (terms defined in s. 218.3(1)), the investor is deemed for the purposes of the Act (other than section 150) to have disposed at that time, for proceeds equal to the assessable distribution, of a property that is taxable Canadian property with nil adjusted cost base immediately before that time and otherwise identical to the investment (prose conditions marked debt)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.International.rule_ITA_218_3_2A, and_assoc]

end rule_ITA_218_3_2A

namespace rule_ITA_218_3_2B

abbrev CaseFacts := Findings (IntlCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.International.rule_ITA_218_3_2B.intlCond.any (evalIntlCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.International.rule_ITA_218_3_2B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a non-resident investor holding a Canadian property mutual fund investment receiving an assessable distribution" = true ∧
    x.premise "Payer pays or credits an amount as, on account of, in lieu of payment of or in satisfaction of an assessable distribution to a non-resident investor holding a Canadian property mutual fund investment" = true ∧
    x.performed "Part XIII.2 investor tax liability: where a payer pays or credits an amount as, on account of, in lieu of payment of or in satisfaction of an assessable distribution to a non-resident investor holding a Canadian property mutual fund investment (terms defined in s. 218.3(1)), the investor is liable to pay an income tax of 15% on the amount of any gain (for greater certainty as determined under section 40) from the paragraph 218.3(2)(a) deemed disposition. Typed formula computes 15% x gain (prose conditions marked debt)." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.International.rule_ITA_218_3_2B, and_assoc]

end rule_ITA_218_3_2B

namespace rule_ITA_218_3_2C

abbrev CaseFacts := Findings (IntlCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.International.rule_ITA_218_3_2C.intlCond.any (evalIntlCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.International.rule_ITA_218_3_2C x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a payer paying or crediting an assessable distribution to a non-resident investor" = true ∧
    x.premise "Payer pays or credits an amount as, on account of, in lieu of payment of or in satisfaction of an assessable distribution to a non-resident investor holding a Canadian property mutual fund investment" = true ∧
    x.performed "Part XIII.2 withholding duty: where a payer pays or credits an amount as, on account of, in lieu of payment of or in satisfaction of an assessable distribution to a non-resident investor holding a Canadian property mutual fund investment (terms defined in s. 218.3(1)), the payer shall, notwithstanding any agreement or law to the contrary, deduct or withhold 15% from the amount paid or credited (prose conditions marked debt)." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.International.rule_ITA_218_3_2C, and_assoc]

end rule_ITA_218_3_2C

namespace rule_ITA_218_3_2D

abbrev CaseFacts := Findings (IntlCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.International.rule_ITA_218_3_2D.intlCond.any (evalIntlCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.International.rule_ITA_218_3_2D x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a payer paying or crediting an assessable distribution to a non-resident investor" = true ∧
    x.premise "Payer pays or credits an amount as, on account of, in lieu of payment of or in satisfaction of an assessable distribution to a non-resident investor holding a Canadian property mutual fund investment" = true ∧
    x.performed "Part XIII.2 remittance duty: where a payer pays or credits an amount as, on account of, in lieu of payment of or in satisfaction of an assessable distribution to a non-resident investor holding a Canadian property mutual fund investment, the payer shall, notwithstanding any agreement or law to the contrary, immediately remit the 15% amount withheld to the Receiver General on behalf of the investor on account of the tax (prose conditions marked debt)." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.International.rule_ITA_218_3_2D, and_assoc]

end rule_ITA_218_3_2D

namespace rule_ITA_218_3_2E

abbrev CaseFacts := Findings (IntlCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.International.rule_ITA_218_3_2E.intlCond.any (evalIntlCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.International.rule_ITA_218_3_2E x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a payer paying or crediting an assessable distribution to a non-resident investor" = true ∧
    x.premise "Payer pays or credits an amount as, on account of, in lieu of payment of or in satisfaction of an assessable distribution to a non-resident investor holding a Canadian property mutual fund investment" = true ∧
    x.performed "Part XIII.2 reporting duty: where a payer pays or credits an amount as, on account of, in lieu of payment of or in satisfaction of an assessable distribution to a non-resident investor holding a Canadian property mutual fund investment, the payer shall, notwithstanding any agreement or law to the contrary, submit with the remittance a statement in prescribed form (prose conditions marked debt)." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.International.rule_ITA_218_3_2E, and_assoc]

end rule_ITA_218_3_2E

namespace rule_ITA_90_1

abbrev CaseFacts := Findings (IntlCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.International.rule_ITA_90_1.intlCond.any (evalIntlCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.International.rule_ITA_90_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer resident in Canada receiving a dividend from a non-resident corporation" = true ∧
    x.premise "Taxpayer is resident in Canada" = true ∧
    x.premise "Taxpayer received a dividend on a share of a non-resident corporation in the year" = true ∧
    x.performed "In computing the income for a taxation year of a taxpayer resident in Canada, there is to be included any amount received in the year as, on account or in lieu of payment of, or in satisfaction of, a dividend on a share owned by the taxpayer of the capital stock of a non-resident corporation (prose conditions marked debt)." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.International.rule_ITA_90_1, and_assoc]

end rule_ITA_90_1

namespace rule_ITA_90_6

abbrev CaseFacts := Findings (IntlCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.International.rule_ITA_90_6.intlCond.any (evalIntlCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.International.rule_ITA_90_6 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer resident in Canada whose foreign affiliate makes an upstream loan" = true ∧
    x.premise "Subsection 15(2) does not apply" = true ∧
    x.premise "Specified debtor receives a loan from or becomes indebted to a foreign affiliate (or creditor partnership) of a Canadian resident taxpayer" = true ∧
    x.defeats "15(2)" = false ∧
    x.performed "Upstream loan rule: except where subsection 15(2) applies (named gap), if a specified debtor in respect of a Canadian resident taxpayer receives a loan from or becomes indebted to a foreign affiliate of the taxpayer (or a partnership of which such an affiliate is a member), the specified amount of the loan or indebtedness is included in computing the taxpayer's income for the year. Definitions of 'specified debtor' and 'specified amount' and exceptions/deductions in ss. 90(7)-(15) are named gaps (prose conditions marked debt)." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.International.rule_ITA_90_6, and_assoc]

end rule_ITA_90_6

namespace rule_ITA_91_1

abbrev CaseFacts := Findings (IntlCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.International.rule_ITA_91_1.intlCond.any (evalIntlCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.International.rule_ITA_91_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer resident in Canada owning shares of a controlled foreign affiliate" = true ∧
    x.premise "Taxpayer is resident in Canada" = true ∧
    x.premise "Taxpayer owns shares of a controlled foreign affiliate whose taxation year ends in the taxpayer's taxation year" = true ∧
    x.performed "FAPI inclusion: in computing the income for a taxation year of a taxpayer resident in Canada, there shall be included, in respect of each share owned of a controlled foreign affiliate (CFA), as income from the share, the share's participating percentage (s. 95(1), named gap) of any CFA's foreign accrual property income (FAPI) for each taxation year of the affiliate ending in the taxpayer's taxation year (prose conditions marked debt)." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.International.rule_ITA_91_1, and_assoc]

end rule_ITA_91_1

namespace rule_ITA_91_4

abbrev CaseFacts := Findings (IntlCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.International.rule_ITA_91_4.intlCond.any (evalIntlCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.International.rule_ITA_91_4 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer with a subsection 91(1) income inclusion in respect of a share in the current or 5 immediately preceding taxation years" = true ∧
    x.premise "By virtue of subsection 91(1), an amount in respect of a share (the 'income amount') was included in computing the taxpayer's income for the taxation year or any of the 5 immediately preceding taxation years" = true ∧
    x.premise "Only the portion of foreign accrual tax applicable to the income amount that was not deductible under subsection 91(4) in any previous year enters paragraph (a)" = true ∧
    x.invoked "Foreign accrual tax (FAT) deduction: where an amount in respect of a share (the 'income amount') was included under s. 91(1) in computing the taxpayer's income for the taxation year or any of the 5 immediately preceding taxation years, the taxpayer may deduct the lesser of (a) the portion of foreign accrual tax (s. 95(1), named gap) applicable to the income amount that was not deductible under s. 91(4) in any previous year multiplied by the taxpayer's relevant tax factor for the year, and (b) the amount, if any, by which the income amount exceeds the total of the amounts in respect of that share deductible under s. 91(4) in any of the 5 immediately preceding taxation years in respect of the income amount. Typed formula computes lesser(fatNotPreviouslyDeductible x rtf, excess(incomeAmount, priorDeductibleAmounts)) (prose conditions marked debt)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.International.rule_ITA_91_4, and_assoc]

end rule_ITA_91_4

namespace rule_ITA_91_5

abbrev CaseFacts := Findings (IntlCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.International.rule_ITA_91_5.intlCond.any (evalIntlCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.International.rule_ITA_91_5 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a Canadian resident receiving a taxable-surplus dividend from a controlled foreign affiliate" = true ∧
    x.premise "Taxpayer resident in Canada received a dividend on a share of a current or former controlled foreign affiliate" = true ∧
    x.premise "Portion of the dividend is prescribed to be paid out of taxable surplus" = true ∧
    x.invoked "Previously taxed FAPI deduction: where a Canadian resident receives a dividend on a share of a corporation that was at any time a CFA, the taxpayer may deduct, in respect of the taxable-surplus portion of the dividend, the lesser of (a) the amount by which that portion exceeds any para. 113(1)(b) deduction, and (b) the amount, if any, by which prior para. 92(1)(a) ACB additions exceed prior para. 92(1)(b) ACB deductions. Typed formula computes lesser(excess(taxableSurplusDividend, s113bDeduction), excess(acbAdditions, acbDeductions)) (Reg. 5900 taxable surplus rules are a named gap; prose conditions marked debt)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.International.rule_ITA_91_5, and_assoc]

end rule_ITA_91_5

namespace rule_ITA_92_1

abbrev CaseFacts := Findings (IntlCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.International.rule_ITA_92_1.intlCond.any (evalIntlCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.International.rule_ITA_92_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer resident in Canada computing ACB of foreign affiliate shares" = true ∧
    x.premise "Taxpayer resident in Canada owns a share of a foreign affiliate" = true ∧
    x.defeats "95(2)(f.11)(ii)(D)" = false ∧
    x.performed "In computing the adjusted cost base (ACB) of a share of a foreign affiliate owned by a Canadian resident: (a) add any s. 91(1)/(3) FAPI inclusions (subject to the clause 95(2)(f.11)(ii)(D) carve-out, named gap), and (b) deduct (i) any s. 91(2)/(4) deductions and (ii) dividends received to the extent deducted under s. 91(5). Attribution cross-references (ss. 56(4.1), 74.1-75) are named gaps (prose conditions marked debt)." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.International.rule_ITA_92_1, and_assoc]

end rule_ITA_92_1

namespace rule_ITA_93_1

abbrev CaseFacts := Findings (IntlCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.International.rule_ITA_93_1.intlCond.any (evalIntlCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.International.rule_ITA_93_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a corporation resident in Canada disposing (or whose foreign affiliate disposes) of foreign affiliate shares" = true ∧
    x.premise "Corporation resident in Canada (or another foreign affiliate of it) disposes of shares of a particular foreign affiliate" = true ∧
    x.premise "Corporation elects in accordance with prescribed rules for an elected amount not exceeding the gain otherwise determined" = true ∧
    x.defeats "53(1)(a)" = false ∧
    x.invoked "Section 93(1) dividend election: if a Canadian resident corporation elects in accordance with prescribed rules (Reg. 5902, named gap) on a disposition of shares of a particular foreign affiliate (by itself or another foreign affiliate), (a) the elected amount (not exceeding the gain otherwise determined) is deemed (i) a dividend received on the share immediately before disposition and (ii) not proceeds of disposition; and (b) any s. 40(3) negative-ACB deemed gain is reduced correspondingly (prose conditions marked debt)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.International.rule_ITA_93_1, and_assoc]

end rule_ITA_93_1

namespace rule_ITA_95_1_FA

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.International.rule_ITA_95_1_FA x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Definition of 'foreign affiliate' of a taxpayer resident in Canada: a non-resident corporation in which (a) the taxpayer's equity percentage is at least 1%, AND (b) the total equity percentages of the taxpayer and related persons (ignoring equity percentages in the taxpayer or related persons) is at least 10%; except that a corporation is not a foreign affiliate of a non-resident-owned investment corporation (NRO, named gap). Related persons (s. 251) is a named gap." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.International.rule_ITA_95_1_FA, and_assoc]

end rule_ITA_95_1_FA

namespace rule_ITA_95_1_CFA

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.International.rule_ITA_95_1_CFA x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Definition of 'controlled foreign affiliate' (CFA) of a Canadian resident taxpayer: (a) a foreign affiliate controlled by the taxpayer, or (b) a foreign affiliate that would be controlled by the taxpayer if the taxpayer owned all shares owned by (i) the taxpayer, (ii) persons not dealing at arm's length with the taxpayer, (iii) any set of not more than 4 other Canadian resident shareholders ('relevant Canadian shareholders'), and (iv) persons not dealing at arm's length with any relevant Canadian shareholder. 'Control' (de jure case law) and arm's length (s. 251) are named gaps." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.International.rule_ITA_95_1_CFA, and_assoc]

end rule_ITA_95_1_CFA

namespace rule_ITA_95_1_RTF

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.International.rule_ITA_95_1_RTF x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Definition of 'relevant tax factor' (RTF): (a) for a corporation (other than a CCPC or substantive CCPC) or a partnership whose resident members are all non-CCPC/non-substantive-CCPC corporations, 1 / (A - B), where A is the para. 123(1)(a) rate (38%) and B is the s. 123.4 general rate reduction percentage (13%, giving 1/0.25 = 4; prose formula debt because Expr lacks division by variable); and (b) in any other case (individuals, CCPCs, substantive CCPCs), 1.9. Sections 123(1)(a), 123.4, and CCPC/substantive CCPC definitions are named gaps." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.International.rule_ITA_95_1_RTF, and_assoc]

end rule_ITA_95_1_RTF

namespace rule_ITA_95_1_FAPI

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.International.rule_ITA_95_1_FAPI x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Definition of 'foreign accrual property income' (FAPI) of a foreign affiliate: (A + A.1 + A.2 + B + C) - (D + E + F + F.1 + G + H), capturing net income from property, businesses other than active businesses, non-qualifying businesses, and specified taxable capital gains minus allowable capital losses and foreign accrual property losses (FAPLs). Full sub-component formulas (A through H), s. 95(2) recharacterization rules, and s. 18.4 hybrid mismatch rules are named gaps (partial coverage; prose formula debt)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.International.rule_ITA_95_1_FAPI, and_assoc]

end rule_ITA_95_1_FAPI

namespace rule_ITA_95_4_DEP

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.International.rule_ITA_95_4_DEP x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Definition of 'direct equity percentage' in section 95: (a) for each class of issued shares of the corporation, determine the proportion of 100 that shares of that class owned by the person bear to total issued shares of that class, and (b) select the highest such proportion (not less than any other class proportion), expressed as a percentage (prose formula debt: requires max over share classes)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.International.rule_ITA_95_4_DEP, and_assoc]

end rule_ITA_95_4_DEP

namespace rule_ITA_95_4_EP

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.International.rule_ITA_95_4_EP x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Definition of 'equity percentage' in section 95: total of (a) the person's direct equity percentage in the particular corporation and (b) all products of the person's equity percentage in any other corporation multiplied by that corporation's direct equity percentage in the particular corporation; except that for 'participating percentage' in s. 95(1), para. (b) excludes corporations resident in Canada (recursive ownership-chain formula is prose formula debt)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.International.rule_ITA_95_4_EP, and_assoc]

end rule_ITA_95_4_EP

namespace rule_ITA_113_1_AD

abbrev CaseFacts := Findings (IntlCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.International.rule_ITA_113_1_AD.intlCond.any (evalIntlCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.International.rule_ITA_113_1_AD x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a corporation resident in Canada receiving a dividend from a foreign affiliate" = true ∧
    x.premise "Corporation is resident in Canada and received a dividend on a share of a foreign affiliate" = true ∧
    x.premise "Dividend portion is prescribed to be paid out of exempt surplus (para (a)) or pre-acquisition surplus (para (d))" = true ∧
    x.invoked "A corporation resident in Canada receiving a dividend on a share of a foreign affiliate may deduct in computing taxable income: (a) 100% of the portion prescribed to be paid out of exempt surplus, and (d) 100% of the portion prescribed to be paid out of pre-acquisition surplus (which reduces share ACB under s. 53(2)(b), named gap). Surplus definitions and prescribed elections (Reg. Part LIX) are named gaps (prose conditions marked debt)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.International.rule_ITA_113_1_AD, and_assoc]

end rule_ITA_113_1_AD

namespace rule_ITA_113_1_A1

abbrev CaseFacts := Findings (IntlCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.International.rule_ITA_113_1_A1.intlCond.any (evalIntlCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.International.rule_ITA_113_1_A1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a corporation resident in Canada receiving a hybrid-surplus dividend from a foreign affiliate" = true ∧
    x.premise "Corporation is resident in Canada and received a dividend on a share of a foreign affiliate" = true ∧
    x.premise "Dividend portion is prescribed to be paid out of hybrid surplus" = true ∧
    x.invoked "For a dividend portion prescribed to be paid out of hybrid surplus (Reg. Part LIX, named gap), a Canadian resident corporation may deduct: (i) 1/2 of the hybrid-surplus dividend portion, PLUS (ii) the lesser of (A) [hybrid underlying foreign tax x excess(RTF, 1/2) + hybrid non-business-income tax x RTF] and (B) 1/2 of the hybrid-surplus dividend portion (so total deduction never exceeds the hybrid-surplus dividend). Typed formula computes 1/2 x hybridSurplusDiv + lesser(hybridUft x excess(rtf, 1/2) + hybridNbit x rtf, 1/2 x hybridSurplusDiv) (non-business-income tax definition in s. 126(7) is a named gap; prose conditions marked debt)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.International.rule_ITA_113_1_A1, and_assoc]

end rule_ITA_113_1_A1

namespace rule_ITA_113_1_B

abbrev CaseFacts := Findings (IntlCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.International.rule_ITA_113_1_B.intlCond.any (evalIntlCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.International.rule_ITA_113_1_B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a corporation resident in Canada receiving a taxable-surplus dividend from a foreign affiliate" = true ∧
    x.premise "Corporation is resident in Canada and received a dividend on a share of a foreign affiliate" = true ∧
    x.premise "Dividend portion is prescribed to be paid out of taxable surplus" = true ∧
    x.invoked "For a dividend portion prescribed to be paid out of taxable surplus (Reg. Part LIX, named gap), a Canadian resident corporation may deduct the lesser of (i) prescribed underlying foreign tax (UFT) applicable to the taxable-surplus dividend multiplied by excess(RTF, 1), and (ii) that taxable-surplus portion of the dividend. Typed formula computes lesser(uft x excess(rtf, 1), taxableSurplusDiv) (prose conditions marked debt)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.International.rule_ITA_113_1_B, and_assoc]

end rule_ITA_113_1_B

namespace rule_ITA_113_1_C

abbrev CaseFacts := Findings (IntlCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.International.rule_ITA_113_1_C.intlCond.any (evalIntlCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.International.rule_ITA_113_1_C x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a corporation resident in Canada paying foreign withholding tax on a taxable-surplus dividend" = true ∧
    x.premise "Corporation is resident in Canada and received a taxable-surplus dividend from a foreign affiliate" = true ∧
    x.premise "Corporation paid non-business-income tax applicable to that taxable-surplus dividend" = true ∧
    x.invoked "For a taxable-surplus dividend from a foreign affiliate, a Canadian resident corporation may additionally deduct the lesser of (i) non-business-income tax (NBIT, e.g. foreign dividend withholding tax) paid by the corporation applicable to the taxable-surplus dividend multiplied by RTF, and (ii) the amount by which the taxable-surplus dividend portion exceeds the para. 113(1)(b) deduction. Typed formula computes lesser(nbit x rtf, excess(taxableSurplusDiv, s113bDed)) (non-business-income tax definition in s. 126(7) is a named gap; prose conditions marked debt)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.International.rule_ITA_113_1_C, and_assoc]

end rule_ITA_113_1_C

end CaLaw.Semantics.NextOtherInternational
