import CaLaw.Rules.EiSpecialBenefits
import CaLaw.Semantics.NextOther

namespace CaLaw.Semantics.NextOtherEiSpecialBenefits
open CaLaw.Semantics.NextOther CaLaw.Rules
set_option maxRecDepth 8192
set_option maxHeartbeats 1000000

namespace rule_EIA_12_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSpecialBenefits.rule_EIA_12_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Maximum weeks of special benefits in a benefit period: (a) pregnancy (maternity): 15 weeks; (b) parental care of new-born or adopted child(ren) per s. 23 election: (i) 35 weeks (standard) or (ii) 61 weeks (extended); (c) prescribed illness, injury, or quarantine (sickness): 26 weeks; (d) compassionate care (s. 23.1(2)): 26 weeks; (e) critically ill child (s. 23.2(1)): 35 weeks; (f) critically ill adult (s. 23.3(1)): 15 weeks. Prescribed illness/injury/quarantine (EI Regulations) is a named gap." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSpecialBenefits.rule_EIA_12_3, and_assoc]

end rule_EIA_12_3

namespace rule_EIA_12_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSpecialBenefits.rule_EIA_12_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Per-event maximums for maternity and parental benefits: (a) 15 weeks for a single pregnancy; (b) for care of one or more new-born or adopted children from a single pregnancy or placement: (i) under standard election (s. 12(3)(b)(i)), 35 weeks (or 40 weeks if divided between claimants under s. 23), or (ii) under extended election (s. 12(3)(b)(ii)), 61 weeks (or 69 weeks if divided under s. 23)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSpecialBenefits.rule_EIA_12_4, and_assoc]

end rule_EIA_12_4

namespace rule_EIA_12_4_01

abbrev CaseFacts := Findings (EiSpecialClaimant)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiSpecialBenefits.rule_EIA_12_4_01.eiSpecialCond.any (evalEiSpecialCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSpecialBenefits.rule_EIA_12_4_01 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "A claim is made under Part I (s. 23) and a claim is made under Part VII.1 (s. 152.05) in respect of the same child or children" = true ∧
    x.candidate "Combined Part I / Part VII.1 parental maximum: if claims are made under both Part I (s. 23) and Part VII.1 (s. 152.05, self-employed parental, in ei-self-employed-fishing, named gap) for the same child(ren), combined maximum weeks under the Act are (a) 35 (or 40 if divided) under standard election, or (b) 61 (or 69 if divided) under extended election (prose conditions marked debt)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSpecialBenefits.rule_EIA_12_4_01, and_assoc]

end rule_EIA_12_4_01

namespace rule_EIA_12_4_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSpecialBenefits.rule_EIA_12_4_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Per-family-member compassionate care maximum: even if more than one claim or medical certificate is issued under the Act (including s. 23.1) for the same reason and family member, maximum payable weeks are 26 weeks within the 52-week period starting on the first day of the week under para. 23.1(4)(a)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSpecialBenefits.rule_EIA_12_4_1, and_assoc]

end rule_EIA_12_4_1

namespace rule_EIA_21_1

abbrev CaseFacts := Findings (EiSpecialClaimant)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiSpecialBenefits.rule_EIA_21_1.eiSpecialCond.any (evalEiSpecialCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSpecialBenefits.rule_EIA_21_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a minor attachment claimant" = true ∧
    x.premise "Claimant is a minor attachment claimant (<600 insurable hours)" = true ∧
    x.premise "Claimant ceased work because of illness, injury, or quarantine" = true ∧
    x.premise "Claimant remains unable to work because of that illness, injury, or quarantine" = true ∧
    x.performed "Minor attachment sickness disentitlement: a minor attachment claimant (defined in s. 6(1), ei-regular-benefits) who ceases work because of illness, injury, or quarantine is not entitled to receive benefits while unable to work for that reason (prose conditions marked debt)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSpecialBenefits.rule_EIA_21_1, and_assoc]

end rule_EIA_21_1

namespace rule_EIA_21_2

abbrev CaseFacts := Findings (EiSpecialClaimant)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiSpecialBenefits.rule_EIA_21_2.eiSpecialCond.any (evalEiSpecialCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSpecialBenefits.rule_EIA_21_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Commission" = true ∧
    x.premise "Sickness benefits are payable under the Act" = true ∧
    x.premise "Allowances, money, or other benefits are payable for the same illness, injury, or quarantine under a provincial law" = true ∧
    x.performed "Provincial sickness benefit offset: if EI sickness benefits are payable and allowances, money, or other benefits are payable for that illness, injury, or quarantine under a provincial law, EI benefits shall be reduced or eliminated as prescribed (EI Regulations, named gap; prose conditions marked debt)." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSpecialBenefits.rule_EIA_21_2, and_assoc]

end rule_EIA_21_2

namespace rule_EIA_21_3

abbrev CaseFacts := Findings (EiSpecialClaimant)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiSpecialBenefits.rule_EIA_21_3.eiSpecialCond.any (evalEiSpecialCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSpecialBenefits.rule_EIA_21_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Commission" = true ∧
    x.premise "Subject to subsection 19(3)" = true ∧
    x.premise "Sickness benefits are payable for a week of unemployment and employer premium-reduced plan benefits are payable for that week" = true ∧
    x.defeats "19(3)" = false ∧
    x.performed "Employer wage-loss plan deduction (sickness): subject to s. 19(3) (undeclared earnings, named gap), where sickness benefits are payable for a week of unemployment, any allowances, money, or other benefits payable for that week under an employer plan with a reduced employer premium under s. 69(1) regulations (ei-premiums-earnings, named gap) shall be deducted from those benefits (prose conditions marked debt)." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSpecialBenefits.rule_EIA_21_3, and_assoc]

end rule_EIA_21_3

namespace rule_EIA_22_1

abbrev CaseFacts := Findings (EiSpecialClaimant)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiSpecialBenefits.rule_EIA_22_1.eiSpecialCond.any (evalEiSpecialCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSpecialBenefits.rule_EIA_22_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Commission" = true ∧
    x.premise "Claimant is a major attachment claimant (>=600 insurable hours)" = true ∧
    x.premise "Claimant proves her pregnancy" = true ∧
    x.defeats "22(2)" = false ∧
    x.defeats "22(3)" = false ∧
    x.defeats "22(5)" = false ∧
    x.defeats "22(6)" = false ∧
    x.performed "Maternity benefits entitlement: despite section 18 (availability disentitlement, ei-regular-benefits), but subject to section 22, benefits are payable to a major attachment claimant (s. 6(1), ei-regular-benefits) who proves her pregnancy (prose conditions marked debt)." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSpecialBenefits.rule_EIA_22_1, and_assoc]

end rule_EIA_22_1

namespace rule_EIA_22_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSpecialBenefits.rule_EIA_22_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "12(3)" = false ∧
    x.defeats "12(4)" = false ∧
    x.candidate "Maternity benefit window: subject to section 12, maternity benefits are payable for each week of unemployment in the period (a) starting the earlier of 12 weeks before expected confinement and the actual confinement week, and (b) ending 17 weeks after the later of expected confinement week and actual confinement week." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSpecialBenefits.rule_EIA_22_2, and_assoc]

end rule_EIA_22_2

namespace rule_EIA_22_3

abbrev CaseFacts := Findings (EiSpecialClaimant)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiSpecialBenefits.rule_EIA_22_3.eiSpecialCond.any (evalEiSpecialCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSpecialBenefits.rule_EIA_22_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Commission" = true ∧
    x.premise "Maternity benefits are payable under the Act" = true ∧
    x.premise "Allowances, money, or other benefits are payable for that pregnancy under a provincial law" = true ∧
    x.performed "Provincial pregnancy benefit offset: when EI maternity benefits are payable and allowances, money, or other benefits are payable for that pregnancy under a provincial law (e.g. QPIP), EI benefits shall be reduced or eliminated as prescribed (EI Regulations, named gap; prose conditions marked debt)." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSpecialBenefits.rule_EIA_22_3, and_assoc]

end rule_EIA_22_3

namespace rule_EIA_22_5

abbrev CaseFacts := Findings (EiSpecialClaimant)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiSpecialBenefits.rule_EIA_22_5.eiSpecialCond.any (evalEiSpecialCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSpecialBenefits.rule_EIA_22_5 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Commission" = true ∧
    x.premise "Subject to subsection 19(3)" = true ∧
    x.premise "Maternity benefits are payable for a week of unemployment and employer premium-reduced plan benefits are payable for that week" = true ∧
    x.defeats "19(3)" = false ∧
    x.performed "Employer wage-loss plan deduction (maternity): subject to s. 19(3) (named gap), where maternity benefits are payable for a week of unemployment, allowances, money, or other benefits payable for that week under an employer plan with a reduced premium under s. 69(1) regulations (named gap) shall be deducted (prose conditions marked debt)." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSpecialBenefits.rule_EIA_22_5, and_assoc]

end rule_EIA_22_5

namespace rule_EIA_22_6

abbrev CaseFacts := Findings (EiSpecialClaimant)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiSpecialBenefits.rule_EIA_22_6.eiSpecialCond.any (evalEiSpecialCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSpecialBenefits.rule_EIA_22_6 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "A child born of the claimant's pregnancy is hospitalized" = true ∧
    x.candidate "Hospitalized newborn extension of maternity window: if a child born of the claimant's pregnancy is hospitalized, the s. 22(2) maternity period is extended by the number of weeks the child is hospitalized (subject to the overall cap in s. 22(7), named gap; prose conditions marked debt)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSpecialBenefits.rule_EIA_22_6, and_assoc]

end rule_EIA_22_6

namespace rule_EIA_23_1

abbrev CaseFacts := Findings (EiSpecialClaimant)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiSpecialBenefits.rule_EIA_23_1.eiSpecialCond.any (evalEiSpecialCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSpecialBenefits.rule_EIA_23_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Commission" = true ∧
    x.premise "Claimant is a major attachment claimant (>=600 insurable hours)" = true ∧
    x.premise "Claimant is caring for new-born child(ren) or child(ren) placed for adoption under provincial law" = true ∧
    x.defeats "23(2)" = false ∧
    x.defeats "23(1.1)" = false ∧
    x.defeats "23(1.2)" = false ∧
    x.defeats "23(1.3)" = false ∧
    x.defeats "23(4)" = false ∧
    x.performed "Parental benefits entitlement: despite section 18 (availability disentitlement, ei-regular-benefits), but subject to section 23, benefits are payable to a major attachment claimant to care for one or more new-born children or children placed for adoption under provincial adoption laws (prose conditions marked debt)." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSpecialBenefits.rule_EIA_23_1, and_assoc]

end rule_EIA_23_1

namespace rule_EIA_23_ELECT

abbrev CaseFacts := Findings (EiSpecialClaimant)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiSpecialBenefits.rule_EIA_23_ELECT.eiSpecialCond.any (evalEiSpecialCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSpecialBenefits.rule_EIA_23_ELECT x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a claimant claiming parental benefits under section 23" = true ∧
    x.premise "Claimant makes a claim for parental benefits under section 23" = true ∧
    x.performed "Standard vs extended parental election: in a s. 23 claim, the claimant shall elect either standard parental weeks under subpara. 12(3)(b)(i) (35 weeks at 55% rate) or extended parental weeks under subpara. 12(3)(b)(ii) (61 weeks at 33% rate) (prose conditions marked debt)." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSpecialBenefits.rule_EIA_23_ELECT, and_assoc]

end rule_EIA_23_ELECT

namespace rule_EIA_23_IRREV

abbrev CaseFacts := Findings (EiSpecialClaimant)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiSpecialBenefits.rule_EIA_23_IRREV.eiSpecialCond.any (evalEiSpecialCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSpecialBenefits.rule_EIA_23_IRREV x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a claimant who has made a parental election" = true ∧
    x.premise "Benefits have been paid under section 23 or section 152.05 for the same child or children" = true ∧
    x.performed "Irrevocability of parental election: the s. 23(1.1) election is irrevocable once benefits are paid under section 23 or section 152.05 (self-employed parental, named gap) in respect of the same child or children (prose conditions marked debt)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSpecialBenefits.rule_EIA_23_IRREV, and_assoc]

end rule_EIA_23_IRREV

namespace rule_EIA_23_FIRST

abbrev CaseFacts := Findings (EiSpecialClaimant)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiSpecialBenefits.rule_EIA_23_FIRST.eiSpecialCond.any (evalEiSpecialCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSpecialBenefits.rule_EIA_23_FIRST x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "both claimants (or the claimant and the Part VII.1 individual) claiming parental benefits for the same child(ren)" = true ∧
    x.premise "Two claimants claim parental benefits under s. 23 (or s. 23 and s. 152.05) for the same child(ren)" = true ∧
    x.performed "First-to-elect binding rule: where two major attachment claimants claim under s. 23 (or one under s. 23 and one under s. 152.05, named gap) for the same child(ren), the standard/extended election made by the first claimant to make a claim is binding on both (prose conditions marked debt)." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSpecialBenefits.rule_EIA_23_FIRST, and_assoc]

end rule_EIA_23_FIRST

namespace rule_EIA_23_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSpecialBenefits.rule_EIA_23_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "12(3)" = false ∧
    x.defeats "12(4)" = false ∧
    x.defeats "12(4.01)" = false ∧
    x.candidate "Parental benefit window: subject to section 12, parental benefits are payable for each week of unemployment in the period (a) starting with the week of birth or actual adoption placement, and (b) ending 52 weeks after that week (extended to 78 weeks for extended parental election under s. 23(3.21), named gap)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSpecialBenefits.rule_EIA_23_2, and_assoc]

end rule_EIA_23_2

namespace rule_EIA_23_4_STD

abbrev CaseFacts := Findings (EiSpecialClaimant)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiSpecialBenefits.rule_EIA_23_4_STD.eiSpecialCond.any (evalEiSpecialCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSpecialBenefits.rule_EIA_23_4_STD x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "two claimants sharing standard parental benefits for the same child(ren)" = true ∧
    x.premise "Two claimants claim parental benefits for the same child(ren) under standard election (subpara. 12(3)(b)(i))" = true ∧
    x.invoked "Division of standard parental weeks: where two claimants claim standard parental benefits (s. 12(3)(b)(i) / s. 152.14(1)(b)(i)) for the same child(ren), weeks may be divided between them up to a combined maximum of 40 weeks, with each individual claimant capped at 35 weeks (so a single claimant cannot exceed 35), or per prescribed rules (EI Regulations, named gap) if they cannot agree. Part VII.1 cross-references (ss. 152.05, 152.14, ei-self-employed-fishing) are named gaps. Typed formula computes lesser(lesser(parent1Weeks, 35) + lesser(parent2Weeks, 35), 40) (prose conditions marked debt)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSpecialBenefits.rule_EIA_23_4_STD, and_assoc]

end rule_EIA_23_4_STD

namespace rule_EIA_23_4_EXT

abbrev CaseFacts := Findings (EiSpecialClaimant)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiSpecialBenefits.rule_EIA_23_4_EXT.eiSpecialCond.any (evalEiSpecialCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSpecialBenefits.rule_EIA_23_4_EXT x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "two claimants sharing extended parental benefits for the same child(ren)" = true ∧
    x.premise "Two claimants claim parental benefits for the same child(ren) under extended election (subpara. 12(3)(b)(ii))" = true ∧
    x.invoked "Division of extended parental weeks: where two claimants claim extended parental benefits (s. 12(3)(b)(ii) / s. 152.14(1)(b)(ii)) for the same child(ren), weeks may be divided between them up to a combined maximum of 69 weeks, with each individual claimant capped at 61 weeks (so a single claimant cannot exceed 61), or per prescribed rules (EI Regulations, named gap) if they cannot agree. Part VII.1 cross-references (ss. 152.05, 152.14, ei-self-employed-fishing) are named gaps. Typed formula computes lesser(lesser(parent1Weeks, 61) + lesser(parent2Weeks, 61), 69) (prose conditions marked debt)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSpecialBenefits.rule_EIA_23_4_EXT, and_assoc]

end rule_EIA_23_4_EXT

namespace rule_EIA_23_1_2

abbrev CaseFacts := Findings (EiSpecialClaimant)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiSpecialBenefits.rule_EIA_23_1_2.eiSpecialCond.any (evalEiSpecialCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSpecialBenefits.rule_EIA_23_1_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Commission" = true ∧
    x.premise "Claimant is a major attachment claimant" = true ∧
    x.premise "Medical doctor or nurse practitioner certifies a serious medical condition with significant risk of death within 26 weeks and need for family care or support" = true ∧
    x.defeats "23.1(4)" = false ∧
    x.defeats "23.1(5)" = false ∧
    x.defeats "23.1(8)" = false ∧
    x.performed "Compassionate care benefits entitlement: despite section 18, but subject to section 23.1, benefits are payable to a major attachment claimant if a medical doctor or nurse practitioner certifies that (a) a family member has a serious medical condition with a significant risk of death within 26 weeks, and (b) the family member requires care or support of one or more family members. 'Family member' (regulations), subparas. (a)(i)-(iii) start-date triggers (partial coverage, referencing s. 10(4)/(5) in ei-regular-benefits), and medical-certificate standards are named gaps (prose conditions marked debt)." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSpecialBenefits.rule_EIA_23_1_2, and_assoc]

end rule_EIA_23_1_2

namespace rule_EIA_23_1_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSpecialBenefits.rule_EIA_23_1_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "12(3)" = false ∧
    x.defeats "12(4.1)" = false ∧
    x.candidate "Compassionate care benefit window: subject to section 12, benefits under s. 23.1 are payable for each week of unemployment in the period (a) starting on the Sunday of the week of first certificate issuance/certification/claim, and (b) ending at the earliest of the week of the family member's death, exhaustion of 26 weeks, or 52 weeks after the start week (s. 23.1(4)(b) details are partial coverage)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSpecialBenefits.rule_EIA_23_1_4, and_assoc]

end rule_EIA_23_1_4

namespace rule_EIA_23_1_5

abbrev CaseFacts := Findings (EiSpecialClaimant)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiSpecialBenefits.rule_EIA_23_1_5.eiSpecialCond.any (evalEiSpecialCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSpecialBenefits.rule_EIA_23_1_5 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "A shorter period is prescribed for the purposes of section 23.1" = true ∧
    x.defeats "23.1(2)" = false ∧
    x.defeats "23.1(4)" = false ∧
    x.candidate "Prescribed shorter compassionate care period: if a shorter period is prescribed by regulation (named gap), (a) the s. 23.1(2) medical certificate must state a significant risk of death within that shorter period, and (b) that shorter period applies for subpara. 23.1(4)(b)(iii) (prose conditions marked debt)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSpecialBenefits.rule_EIA_23_1_5, and_assoc]

end rule_EIA_23_1_5

namespace rule_EIA_23_1_8

abbrev CaseFacts := Findings (EiSpecialClaimant)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiSpecialBenefits.rule_EIA_23_1_8.eiSpecialCond.any (evalEiSpecialCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSpecialBenefits.rule_EIA_23_1_8 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "claimants sharing compassionate care benefits for the same family member" = true ∧
    x.premise "Multiple claimants claim compassionate care benefits under s. 23.1 or s. 152.06 for the same family member" = true ∧
    x.invoked "Division of compassionate care weeks: where two or more claimants claim under s. 23.1 (or s. 152.06, named gap) for the same family member, remaining weeks up to a combined maximum of 26 weeks may be divided as agreed (or per prescribed rules if unable to agree, s. 23.1(9), named gap). Typed formula computes lesser(claimant1Weeks + claimant2Weeks, 26) (2-claimant formula projection; 3+ claimant sharing is a named modeling limit; prose conditions marked debt)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSpecialBenefits.rule_EIA_23_1_8, and_assoc]

end rule_EIA_23_1_8

namespace rule_EIA_23_2_1

abbrev CaseFacts := Findings (EiSpecialClaimant)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiSpecialBenefits.rule_EIA_23_2_1.eiSpecialCond.any (evalEiSpecialCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSpecialBenefits.rule_EIA_23_2_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Commission" = true ∧
    x.premise "Claimant is a major attachment claimant and family member of a critically ill child" = true ∧
    x.premise "Medical doctor or nurse practitioner certifies critical illness, need for care/support, and required period" = true ∧
    x.defeats "23.2(3)" = false ∧
    x.defeats "23.2(2)" = false ∧
    x.defeats "23.2(6)" = false ∧
    x.defeats "23.2(8)" = false ∧
    x.performed "Critically ill child caregiver entitlement: despite section 18, but subject to section 23.2, benefits are payable to a major attachment claimant who is a family member of a critically ill child (defined by regulation, named gap) to care for or support that child if a medical doctor or nurse practitioner certifies (a) the child is critically ill and requires family care/support, and (b) the period care/support is required (prose conditions marked debt)." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSpecialBenefits.rule_EIA_23_2_1, and_assoc]

end rule_EIA_23_2_1

namespace rule_EIA_23_2_2

abbrev CaseFacts := Findings (EiSpecialClaimant)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiSpecialBenefits.rule_EIA_23_2_2.eiSpecialCond.any (evalEiSpecialCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSpecialBenefits.rule_EIA_23_2_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a member of a prescribed class of medical practitioners" = true ∧
    x.premise "Prescribed regulatory circumstances apply" = true ∧
    x.invoked "Prescribed medical practitioner certificate (child): in circumstances set out in the regulations (named gap), the s. 23.2(1) certificate may be issued by a member of a prescribed class of medical practitioners (prose conditions marked debt)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSpecialBenefits.rule_EIA_23_2_2, and_assoc]

end rule_EIA_23_2_2

namespace rule_EIA_23_2_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSpecialBenefits.rule_EIA_23_2_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "12(3)" = false ∧
    x.candidate "Critically ill child benefit window: subject to section 12, benefits under s. 23.2 are payable for each week of unemployment in the period (a) starting on the Sunday of the week of first certificate issuance/certification, and (b) ending at the earliest of the child's death, exhaustion of 35 weeks, or 52 weeks after the start week (para. (b) details are partial coverage)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSpecialBenefits.rule_EIA_23_2_3, and_assoc]

end rule_EIA_23_2_3

namespace rule_EIA_23_2_6

abbrev CaseFacts := Findings (EiSpecialClaimant)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiSpecialBenefits.rule_EIA_23_2_6.eiSpecialCond.any (evalEiSpecialCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSpecialBenefits.rule_EIA_23_2_6 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a claimant claiming critically ill child benefits under section 23.2" = true ∧
    x.premise "Either (a) another claimant for the same child under s. 23.2 or s. 152.061 during the s. 23.2(3) period has served/is serving the waiting period, (b) another claimant claiming at the same time elects to serve it, or (c) the claimant or another claimant meets prescribed requirements" = true ∧
    x.defeats "13" = false ∧
    x.invoked "Waiting-period deferral (critically ill child): a claimant under s. 23.2 may have their s. 13 waiting period deferred until another claim in the same benefit period if (a) another claimant for the same child (under s. 23.2 or s. 152.061, named gap) during the s. 23.2(3) period has served or is serving the waiting period, (b) another claimant claiming at the same time elects to serve it, or (c) the claimant or another claimant for the same child meets prescribed requirements (EI Regulations, named gap; prose conditions marked debt)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSpecialBenefits.rule_EIA_23_2_6, and_assoc]

end rule_EIA_23_2_6

namespace rule_EIA_23_2_8

abbrev CaseFacts := Findings (EiSpecialClaimant)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiSpecialBenefits.rule_EIA_23_2_8.eiSpecialCond.any (evalEiSpecialCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSpecialBenefits.rule_EIA_23_2_8 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "claimants sharing critically ill child benefits for the same child" = true ∧
    x.premise "Multiple claimants claim critically ill child benefits under s. 23.2 or s. 152.061 for the same child" = true ∧
    x.invoked "Division of critically ill child weeks: where multiple claimants claim under s. 23.2 (or s. 152.061, named gap) for the same child, remaining weeks up to a combined maximum of 35 weeks may be divided as agreed, or per prescribed rules (EI Regulations, named gap) if they cannot agree. Typed formula computes lesser(claimant1Weeks + claimant2Weeks, 35) (2-claimant formula projection; 3+ claimant sharing is a named modeling limit; prose conditions marked debt)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSpecialBenefits.rule_EIA_23_2_8, and_assoc]

end rule_EIA_23_2_8

namespace rule_EIA_23_3_1

abbrev CaseFacts := Findings (EiSpecialClaimant)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiSpecialBenefits.rule_EIA_23_3_1.eiSpecialCond.any (evalEiSpecialCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSpecialBenefits.rule_EIA_23_3_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Commission" = true ∧
    x.premise "Claimant is a major attachment claimant and family member of a critically ill adult" = true ∧
    x.premise "Medical doctor or nurse practitioner certifies critical illness, need for care/support, and required period" = true ∧
    x.defeats "23.3(3)" = false ∧
    x.defeats "23.3(2)" = false ∧
    x.defeats "23.3(6)" = false ∧
    x.defeats "23.3(8)" = false ∧
    x.performed "Critically ill adult caregiver entitlement: despite section 18, but subject to section 23.3, benefits are payable to a major attachment claimant who is a family member of a critically ill adult (defined by regulation, named gap) to care for or support that adult if a medical doctor or nurse practitioner certifies (a) the adult is critically ill and requires family care/support, and (b) the period care/support is required (prose conditions marked debt)." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSpecialBenefits.rule_EIA_23_3_1, and_assoc]

end rule_EIA_23_3_1

namespace rule_EIA_23_3_2

abbrev CaseFacts := Findings (EiSpecialClaimant)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiSpecialBenefits.rule_EIA_23_3_2.eiSpecialCond.any (evalEiSpecialCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSpecialBenefits.rule_EIA_23_3_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a member of a prescribed class of medical practitioners" = true ∧
    x.premise "Prescribed regulatory circumstances apply" = true ∧
    x.invoked "Prescribed medical practitioner certificate (adult): in circumstances set out in the regulations (named gap), the s. 23.3(1) certificate may be issued by a member of a prescribed class of medical practitioners (prose conditions marked debt)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSpecialBenefits.rule_EIA_23_3_2, and_assoc]

end rule_EIA_23_3_2

namespace rule_EIA_23_3_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSpecialBenefits.rule_EIA_23_3_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "12(3)" = false ∧
    x.candidate "Critically ill adult benefit window: subject to section 12, benefits under s. 23.3 are payable for each week of unemployment in the period (a) starting on the Sunday of the week of first certificate issuance/certification, and (b) ending at the earliest of the adult's death, exhaustion of 15 weeks, or 52 weeks after the start week (para. (b) details are partial coverage)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSpecialBenefits.rule_EIA_23_3_3, and_assoc]

end rule_EIA_23_3_3

namespace rule_EIA_23_3_6

abbrev CaseFacts := Findings (EiSpecialClaimant)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiSpecialBenefits.rule_EIA_23_3_6.eiSpecialCond.any (evalEiSpecialCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSpecialBenefits.rule_EIA_23_3_6 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "claimants sharing critically ill adult benefits for the same adult" = true ∧
    x.premise "Multiple claimants claim critically ill adult benefits under s. 23.3 or s. 152.062 for the same adult" = true ∧
    x.invoked "Division of critically ill adult weeks: where multiple claimants claim under s. 23.3 (or s. 152.062, named gap) for the same adult, remaining weeks up to a combined maximum of 15 weeks may be divided as agreed, or per prescribed rules (EI Regulations, named gap) if they cannot agree. Typed formula computes lesser(claimant1Weeks + claimant2Weeks, 15) (2-claimant formula projection; 3+ claimant sharing is a named modeling limit; prose conditions marked debt)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSpecialBenefits.rule_EIA_23_3_6, and_assoc]

end rule_EIA_23_3_6

namespace rule_EIA_23_3_8

abbrev CaseFacts := Findings (EiSpecialClaimant)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiSpecialBenefits.rule_EIA_23_3_8.eiSpecialCond.any (evalEiSpecialCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSpecialBenefits.rule_EIA_23_3_8 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a claimant" = true ∧
    x.premise "A critically ill adult benefit window under s. 23.3(3) or s. 152.062(3) is established for the adult" = true ∧
    x.defeats "23.1(2)" = false ∧
    x.defeats "152.06" = false ∧
    x.performed "Non-overlap with compassionate care: compassionate care benefits under section 23.1 (or s. 152.06, named gap) are not payable in respect of an adult during a critically ill adult benefit window established under s. 23.3(3) (or s. 152.062(3), named gap) for that adult (prose conditions marked debt)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSpecialBenefits.rule_EIA_23_3_8, and_assoc]

end rule_EIA_23_3_8

namespace rule_EIA_24_1

abbrev CaseFacts := Findings (EiSpecialClaimant)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiSpecialBenefits.rule_EIA_24_1.eiSpecialCond.any (evalEiSpecialCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSpecialBenefits.rule_EIA_24_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Commission (with Governor in Council approval)" = true ∧
    x.premise "Governor in Council approves the regulations" = true ∧
    x.premise "Claimants are qualified under the Act and employed under an approved work-sharing agreement" = true ∧
    x.invoked "Work-sharing benefit regulations: the Commission may, with Governor in Council approval, make regulations providing for work-sharing benefits to qualified claimants employed under a Commission-approved work-sharing agreement (defining work-sharing employment, maximum weeks, payment method, and benefit rate; paras. (e)-(i) are partial coverage). Regulatory work-sharing scheme is a named gap (prose conditions marked debt)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSpecialBenefits.rule_EIA_24_1, and_assoc]

end rule_EIA_24_1

namespace rule_EIA_153_1_1

abbrev CaseFacts := Findings (EiSpecialClaimant)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EiSpecialBenefits.rule_EIA_153_1_1.eiSpecialCond.any (evalEiSpecialCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiSpecialBenefits.rule_EIA_153_1_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Commission (with Governor in Council approval)" = true ∧
    x.premise "Governor in Council approves the regulations" = true ∧
    x.premise "Insured person has at least 600 hours of insurable employment in their qualifying period" = true ∧
    x.premise "Insured person does not qualify under section 7" = true ∧
    x.performed "Part VIII.1 alternate access to special benefits: despite anything in the Act, the Commission shall, with Governor in Council approval, make regulations establishing a scheme ensuring special benefits are provided to insured persons with at least 600 hours of insurable employment in their qualifying period who do not qualify under section 7 (e.g. in low-unemployment regions where s. 7(2) requires >600 hours; paras. (a)-(b) are partial coverage). Regulatory scheme (EI Regulations) and ss. 153.1(2)-(3) are named gaps (prose conditions marked debt)." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiSpecialBenefits.rule_EIA_153_1_1, and_assoc]

end rule_EIA_153_1_1

end CaLaw.Semantics.NextOtherEiSpecialBenefits
