/-
  CaLaw.Rules.EiSpecialBenefits — rendered from tools/rules_ei-special-benefits.py.
  DO NOT EDIT BY HAND. Re-run: python3 tools/rules_ei-special-benefits.py

  Block: ei-special-benefits (Employment Insurance Act, E-5.6: Part I
  special benefits ss. 12(3)-(4.1), 21-24 and Part VIII.1 s. 153.1).
  Claim issue #111. Statement hash: stmt-c065f679.
-/
import CaLaw.Rules

set_option maxRecDepth 8192
set_option maxHeartbeats 0

namespace CaLaw.Rules.EiSpecialBenefits

open CaLaw.Rules

def sectionLabels : List String := ["1", "2", "3", "4", "5", "6", "7", "7.1", "8", "9", "10", "11", "12", "13", "13.1", "14", "15", "16", "17", "18", "19", "20", "21", "22", "23", "23.1", "23.2", "23.3", "24", "25", "26", "27", "28", "29", "30", "31", "32", "33", "34", "35", "36", "37", "38", "39", "40", "41", "41.1", "42", "43", "44", "45", "46", "46.01", "46.1", "47", "48", "49", "50", "51", "52", "53", "54", "55", "56", "57", "58", "59", "60", "61", "62", "63", "63.1", "64", "65", "65.1", "65.2", "65.21", "65.3", "66", "66.1", "66.2", "66.3", "66.31", "66.32", "66.4", "66.5", "66.6", "67", "68", "69", "70", "70.1", "70.2", "71", "72", "73", "73.1", "74", "75", "76", "77", "77.1", "78", "79", "80", "80.1", "81", "82", "82.01", "82.1", "83", "84", "85", "86", "87", "88", "89", "90", "90.1", "91", "92", "93", "94", "95", "96", "97", "98", "99", "100", "101", "102", "103", "104", "105", "106", "107", "108", "109", "110", "111", "112", "112.1", "113", "114", "115", "116", "117", "118", "119", "120", "121", "122", "123", "124", "125", "126", "127", "128", "129", "130", "131", "132", "133", "134", "135", "136", "137", "138", "139", "140", "141", "142", "143", "144", "145", "146", "147", "148", "149", "150", "151", "152", "152.01", "152.02", "152.03", "152.04", "152.05", "152.06", "152.061", "152.062", "152.07", "152.08", "152.09", "152.1", "152.11", "152.12", "152.13", "152.14", "152.15", "152.151", "152.16", "152.17", "152.18", "152.19", "152.2", "152.21", "152.22", "152.23", "152.24", "152.25", "152.26", "152.27", "152.28", "152.29", "152.3", "152.31", "152.311", "152.32", "152.33", "152.34", "153", "153.1", "153.2", "153.3", "153.4", "153.5", "153.6", "153.7", "153.8", "153.9", "153.10", "153.11", "153.111", "153.12", "153.121", "153.13", "153.1301", "153.1302", "153.1303", "153.1304", "153.1305", "153.1306", "153.1307", "153.1308", "153.1309", "153.13091", "153.1310", "153.14", "153.15", "153.16", "153.161", "153.17", "153.171", "153.172", "153.18", "153.19", "153.191", "153.192", "153.1921", "153.1922", "153.1923", "153.1924", "153.1925", "153.193", "153.194", "153.195", "153.196", "153.197", "154", "155", "156", "157", "158", "159", "160", "161", "162", "163", "164", "165", "166", "167", "168", "169", "170", "171", "172", "173", "174", "175", "176", "177", "178", "179", "180", "181", "182", "183", "184", "185", "186", "187", "188", "189", "190", "1", "2", "3", "4", "5", "6", "7", "8", "9", "10", "11", "12", "13", "14", "15", "16", "17", "18", "1", "2", "3", "4", "5", "6", "7"]

def definitionIds : List String := ["EIA-12-3", "EIA-12-4", "EIA-12-4-01", "EIA-12-4-1", "EIA-22-2", "EIA-22-6", "EIA-23-2", "EIA-23.1-4", "EIA-23.2-3", "EIA-23.3-3"]
def rule_EIA_12_3 : Rule := {
  id := "EIA-12-3"
  provision := "12(3)"
  sectionLabel := "12"
  kind := .definition
  actor := "the Act"
  statement := "Maximum weeks of special benefits in a benefit period: (a) pregnancy (maternity): 15 weeks; (b) parental care of new-born or adopted child(ren) per s. 23 election: (i) 35 weeks (standard) or (ii) 61 weeks (extended); (c) prescribed illness, injury, or quarantine (sickness): 26 weeks; (d) compassionate care (s. 23.1(2)): 26 weeks; (e) critically ill child (s. 23.2(1)): 35 weeks; (f) critically ill adult (s. 23.3(1)): 15 weeks. Prescribed illness/injury/quarantine (EI Regulations) is a named gap."
  conditions := []
  overrides := []
  quote := "The maximum number of weeks for which benefits may be paid in a benefit period (a) because of pregnancy is 15; (b) because the claimant is caring for one or more new-born children of the claimant or one or more children placed with the claimant for the purpose of adoption is, in accordance with the election under section 23, (i) 35, or (ii) 61; (c) because of a prescribed illness, injury or quarantine is 26;"
  amounts := [
    ("15 maximum maternity weeks in para (a)", ⟨15, 1⟩),
    ("35 maximum standard parental weeks per claimant in subpara (b)(i)", ⟨35, 1⟩),
    ("61 maximum extended parental weeks per claimant in subpara (b)(ii)", ⟨61, 1⟩),
    ("26 maximum sickness weeks in para (c)", ⟨26, 1⟩),
    ("26 maximum compassionate care weeks in para (d)", ⟨26, 1⟩),
    ("35 maximum critically ill child weeks in para (e)", ⟨35, 1⟩),
    ("15 maximum critically ill adult weeks in para (f)", ⟨15, 1⟩),
  ]
}

def rule_EIA_12_4 : Rule := {
  id := "EIA-12-4"
  provision := "12(4)"
  sectionLabel := "12"
  kind := .definition
  actor := "the Act"
  statement := "Per-event maximums for maternity and parental benefits: (a) 15 weeks for a single pregnancy; (b) for care of one or more new-born or adopted children from a single pregnancy or placement: (i) under standard election (s. 12(3)(b)(i)), 35 weeks (or 40 weeks if divided between claimants under s. 23), or (ii) under extended election (s. 12(3)(b)(ii)), 61 weeks (or 69 weeks if divided under s. 23)."
  conditions := []
  overrides := []
  quote := "The maximum number of weeks for which benefits may be paid (a) for a single pregnancy is 15; and (b) for the care of one or more new-born or adopted children as a result of a single pregnancy or placement is,"
  amounts := [
    ("15 maximum weeks for a single pregnancy", ⟨15, 1⟩),
    ("35 maximum single-claimant standard parental weeks", ⟨35, 1⟩),
    ("40 maximum shared standard parental weeks", ⟨40, 1⟩),
    ("61 maximum single-claimant extended parental weeks", ⟨61, 1⟩),
    ("69 maximum shared extended parental weeks", ⟨69, 1⟩),
  ]
}

def rule_EIA_12_4_01 : Rule := {
  id := "EIA-12-4-01"
  provision := "12(4.01)"
  sectionLabel := "12"
  kind := .definition
  actor := "the Act"
  statement := "Combined Part I / Part VII.1 parental maximum: if claims are made under both Part I (s. 23) and Part VII.1 (s. 152.05, self-employed parental, in ei-self-employed-fishing, named gap) for the same child(ren), combined maximum weeks under the Act are (a) 35 (or 40 if divided) under standard election, or (b) 61 (or 69 if divided) under extended election (prose conditions marked debt)."
  conditions := [
    "A claim is made under Part I (s. 23) and a claim is made under Part VII.1 (s. 152.05) in respect of the same child or children",
  ]
  overrides := []
  quote := "If a claim is made under this Part in respect of a child or children referred to in paragraph (4)(b) and a claim is made under section 152.05 in respect of the same child or children, the maximum number of weeks of benefits payable under this Act in respect of the child or children is,"
  amounts := [
    ("35 standard combined single-claimant parental weeks", ⟨35, 1⟩),
    ("40 standard combined shared parental weeks", ⟨40, 1⟩),
    ("61 extended combined single-claimant parental weeks", ⟨61, 1⟩),
    ("69 extended combined shared parental weeks", ⟨69, 1⟩),
  ]
  eiSpecialCond := some (.and (.hasFact .partIParentalClaimForSameChild) (.hasFact .partVII1ParentalClaimForSameChild))
}

def rule_EIA_12_4_1 : Rule := {
  id := "EIA-12-4-1"
  provision := "12(4.1)"
  sectionLabel := "12"
  kind := .definition
  actor := "the Act"
  statement := "Per-family-member compassionate care maximum: even if more than one claim or medical certificate is issued under the Act (including s. 23.1) for the same reason and family member, maximum payable weeks are 26 weeks within the 52-week period starting on the first day of the week under para. 23.1(4)(a)."
  conditions := []
  overrides := [
    { kind := .notwithstanding, target := "23.1(2)", targetEncoded := true, words := "Even if more than one claim is made under this Act, at least one of which is made under section 23.1", note := "Caps combined compassionate care claims/certificates across Part I (s. 23.1) and Part VII.1 (s. 152.06) at 26 weeks in 52 weeks." },
    { kind := .notwithstanding, target := "152.06", targetEncoded := false, words := "Even if more than one claim is made under this Act, at least one of which is made under section 23.1", note := "" },
  ]
  quote := "Even if more than one claim is made under this Act, at least one of which is made under section 23.1 — or even if more than one certificate is issued for the purposes of this Act, at least one of which is issued for the purposes of section 23.1 — for the same reason and in respect of the same family member, the maximum number of weeks of benefits payable under this Act in respect of that family member is 26 weeks during the period of 52 weeks"
  amounts := [
    ("26 maximum compassionate care weeks per family member", ⟨26, 1⟩),
    ("52 weeks compassionate care window", ⟨52, 1⟩),
  ]
}

def rule_EIA_21_1 : Rule := {
  id := "EIA-21-1"
  provision := "21(1)"
  sectionLabel := "21"
  kind := .prohibition
  actor := "a minor attachment claimant"
  statement := "Minor attachment sickness disentitlement: a minor attachment claimant (defined in s. 6(1), ei-regular-benefits) who ceases work because of illness, injury, or quarantine is not entitled to receive benefits while unable to work for that reason (prose conditions marked debt)."
  conditions := [
    "Claimant is a minor attachment claimant (<600 insurable hours)",
    "Claimant ceased work because of illness, injury, or quarantine",
    "Claimant remains unable to work because of that illness, injury, or quarantine",
  ]
  overrides := []
  quote := "A minor attachment claimant who ceases work because of illness, injury or quarantine is not entitled to receive benefits while unable to work for that reason."
  eiSpecialCond := some (.and (.and (.and (.hasFact .qualifiesToReceiveBenefits) (.insurableHoursBelow 600)) (.hasFact .ceasedWorkForIllnessInjuryOrQuarantine)) (.hasFact .unableToWorkForThatReason))
}

def rule_EIA_21_2 : Rule := {
  id := "EIA-21-2"
  provision := "21(2)"
  sectionLabel := "21"
  kind := .duty
  actor := "the Commission"
  statement := "Provincial sickness benefit offset: if EI sickness benefits are payable and allowances, money, or other benefits are payable for that illness, injury, or quarantine under a provincial law, EI benefits shall be reduced or eliminated as prescribed (EI Regulations, named gap; prose conditions marked debt)."
  conditions := [
    "Sickness benefits are payable under the Act",
    "Allowances, money, or other benefits are payable for the same illness, injury, or quarantine under a provincial law",
  ]
  overrides := []
  quote := "If benefits are payable to a claimant as a result of illness, injury or quarantine and any allowances, money or other benefits are payable to the claimant for that illness, injury or quarantine under a provincial law, the benefits payable to the claimant under this Act shall be reduced or eliminated as prescribed."
  eiSpecialCond := some (.and (.hasFact .sicknessBenefitsPayableUnderAct) (.hasFact .provincialSicknessBenefitsPayable))
}

def rule_EIA_21_3 : Rule := {
  id := "EIA-21-3"
  provision := "21(3)"
  sectionLabel := "21"
  kind := .duty
  actor := "the Commission"
  statement := "Employer wage-loss plan deduction (sickness): subject to s. 19(3) (undeclared earnings, named gap), where sickness benefits are payable for a week of unemployment, any allowances, money, or other benefits payable for that week under an employer plan with a reduced employer premium under s. 69(1) regulations (ei-premiums-earnings, named gap) shall be deducted from those benefits (prose conditions marked debt)."
  conditions := [
    "Subject to subsection 19(3)",
    "Sickness benefits are payable for a week of unemployment and employer premium-reduced plan benefits are payable for that week",
  ]
  overrides := [
    { kind := .subjectTo, target := "19(3)", targetEncoded := false, words := "Subject to subsection 19(3)", note := "Yields to subsection 19(3) undeclared-earnings rule (outside this slice)." },
  ]
  quote := "Subject to subsection 19(3), if, as a result of illness, injury or quarantine, benefits are payable to a claimant for a week of unemployment, there shall be deducted from those benefits any allowances, money or other benefits payable to the claimant for that week under a plan that covers insured persons employed by an employer and in respect of which the employer’s premium has been reduced in accordance with regulations made under subsection 69(1)."
  eiSpecialCond := some (.and (.hasFact .sicknessBenefitsPayableForWeek) (.hasFact .employerReducedPremiumPlanPayableForWeek))
}

def rule_EIA_22_1 : Rule := {
  id := "EIA-22-1"
  provision := "22(1)"
  sectionLabel := "22"
  kind := .duty
  actor := "the Commission"
  statement := "Maternity benefits entitlement: despite section 18 (availability disentitlement, ei-regular-benefits), but subject to section 22, benefits are payable to a major attachment claimant (s. 6(1), ei-regular-benefits) who proves her pregnancy (prose conditions marked debt)."
  conditions := [
    "Claimant is a major attachment claimant (>=600 insurable hours)",
    "Claimant proves her pregnancy",
  ]
  overrides := [
    { kind := .notwithstanding, target := "18", targetEncoded := false, words := "Despite section 18", note := "Overrides section 18 availability-for-work disentitlement (encoded in ei-regular-benefits)." },
    { kind := .subjectTo, target := "22(2)", targetEncoded := true, words := "subject to this section", note := "Subject to the maternity window, provincial offset, employer-plan deduction, and hospitalization extension rules in s. 22." },
    { kind := .subjectTo, target := "22(3)", targetEncoded := true, words := "subject to this section", note := "" },
    { kind := .subjectTo, target := "22(5)", targetEncoded := true, words := "subject to this section", note := "" },
    { kind := .subjectTo, target := "22(6)", targetEncoded := true, words := "subject to this section", note := "" },
  ]
  quote := "Despite section 18, but subject to this section, benefits are payable to a major attachment claimant who proves her pregnancy."
  eiSpecialCond := some (.and (.and (.hasFact .qualifiesToReceiveBenefits) (.insurableHoursAtLeast 600)) (.hasFact .provesPregnancy))
}

def rule_EIA_22_2 : Rule := {
  id := "EIA-22-2"
  provision := "22(2)"
  sectionLabel := "22"
  kind := .definition
  actor := "the Act"
  statement := "Maternity benefit window: subject to section 12, maternity benefits are payable for each week of unemployment in the period (a) starting the earlier of 12 weeks before expected confinement and the actual confinement week, and (b) ending 17 weeks after the later of expected confinement week and actual confinement week."
  conditions := []
  overrides := [
    { kind := .subjectTo, target := "12(3)", targetEncoded := true, words := "Subject to section 12", note := "Yields to the 15-week maternity maximum in ss. 12(3)(a) and 12(4)(a)." },
    { kind := .subjectTo, target := "12(4)", targetEncoded := true, words := "Subject to section 12", note := "" },
  ]
  quote := "Subject to section 12, benefits are payable to a major attachment claimant under this section for each week of unemployment in the period (a) that begins the earlier of (i) 12 weeks before the week in which her confinement is expected, and (ii) the week in which her confinement occurs; and (b) that ends 17 weeks after the later of"
  amounts := [
    ("12 weeks before expected confinement earliest maternity start", ⟨12, 1⟩),
    ("17 weeks after confinement latest maternity end", ⟨17, 1⟩),
  ]
}

def rule_EIA_22_3 : Rule := {
  id := "EIA-22-3"
  provision := "22(3)"
  sectionLabel := "22"
  kind := .duty
  actor := "the Commission"
  statement := "Provincial pregnancy benefit offset: when EI maternity benefits are payable and allowances, money, or other benefits are payable for that pregnancy under a provincial law (e.g. QPIP), EI benefits shall be reduced or eliminated as prescribed (EI Regulations, named gap; prose conditions marked debt)."
  conditions := [
    "Maternity benefits are payable under the Act",
    "Allowances, money, or other benefits are payable for that pregnancy under a provincial law",
  ]
  overrides := []
  quote := "When benefits are payable to a claimant for unemployment caused by pregnancy and any allowances, money or other benefits are payable to the claimant for that pregnancy under a provincial law, the benefits payable to the claimant under this Act shall be reduced or eliminated as prescribed."
  eiSpecialCond := some (.and (.hasFact .maternityBenefitsPayableUnderAct) (.hasFact .provincialPregnancyBenefitsPayable))
}

def rule_EIA_22_5 : Rule := {
  id := "EIA-22-5"
  provision := "22(5)"
  sectionLabel := "22"
  kind := .duty
  actor := "the Commission"
  statement := "Employer wage-loss plan deduction (maternity): subject to s. 19(3) (named gap), where maternity benefits are payable for a week of unemployment, allowances, money, or other benefits payable for that week under an employer plan with a reduced premium under s. 69(1) regulations (named gap) shall be deducted (prose conditions marked debt)."
  conditions := [
    "Subject to subsection 19(3)",
    "Maternity benefits are payable for a week of unemployment and employer premium-reduced plan benefits are payable for that week",
  ]
  overrides := [
    { kind := .subjectTo, target := "19(3)", targetEncoded := false, words := "Subject to subsection 19(3)", note := "Yields to subsection 19(3) undeclared-earnings rule (outside this slice)." },
  ]
  quote := "Subject to subsection 19(3), if benefits are payable under this section to a major attachment claimant for a week of unemployment, there shall be deducted from those benefits any allowances, money or other benefits payable to the claimant for that week under a plan that covers insured persons employed by an employer and in respect of which the employer’s premium has been reduced in accordance with regulations made under subsection 69(1)."
  eiSpecialCond := some (.and (.and (.and (.hasFact .qualifiesToReceiveBenefits) (.insurableHoursAtLeast 600)) (.hasFact .maternityBenefitsPayableForWeek)) (.hasFact .employerReducedPremiumPlanPayableForWeek))
}

def rule_EIA_22_6 : Rule := {
  id := "EIA-22-6"
  provision := "22(6)"
  sectionLabel := "22"
  kind := .definition
  actor := "the Act"
  statement := "Hospitalized newborn extension of maternity window: if a child born of the claimant's pregnancy is hospitalized, the s. 22(2) maternity period is extended by the number of weeks the child is hospitalized (subject to the overall cap in s. 22(7), named gap; prose conditions marked debt)."
  conditions := [
    "A child born of the claimant's pregnancy is hospitalized",
  ]
  overrides := []
  quote := "If a child who is born of the claimant’s pregnancy is hospitalized, the period during which benefits are payable under subsection (2) shall be extended by the number of weeks during which the child is hospitalized."
  eiSpecialCond := some (.hasFact .childBornOfPregnancyHospitalized)
}

def rule_EIA_23_1 : Rule := {
  id := "EIA-23-1"
  provision := "23(1)"
  sectionLabel := "23"
  kind := .duty
  actor := "the Commission"
  statement := "Parental benefits entitlement: despite section 18 (availability disentitlement, ei-regular-benefits), but subject to section 23, benefits are payable to a major attachment claimant to care for one or more new-born children or children placed for adoption under provincial adoption laws (prose conditions marked debt)."
  conditions := [
    "Claimant is a major attachment claimant (>=600 insurable hours)",
    "Claimant is caring for new-born child(ren) or child(ren) placed for adoption under provincial law",
  ]
  overrides := [
    { kind := .notwithstanding, target := "18", targetEncoded := false, words := "Despite section 18", note := "Overrides section 18 availability-for-work disentitlement (encoded in ei-regular-benefits)." },
    { kind := .subjectTo, target := "23(2)", targetEncoded := true, words := "subject to this section", note := "Subject to the parental election, irrevocability, first-to-elect, window, and week-division rules in s. 23." },
    { kind := .subjectTo, target := "23(1.1)", targetEncoded := true, words := "subject to this section", note := "" },
    { kind := .subjectTo, target := "23(1.2)", targetEncoded := true, words := "subject to this section", note := "" },
    { kind := .subjectTo, target := "23(1.3)", targetEncoded := true, words := "subject to this section", note := "" },
    { kind := .subjectTo, target := "23(4)", targetEncoded := true, words := "subject to this section", note := "" },
  ]
  quote := "Despite section 18, but subject to this section, benefits are payable to a major attachment claimant to care for one or more new-born children of the claimant or one or more children placed with the claimant for the purpose of adoption under the laws governing adoption in the province in which the claimant resides."
  eiSpecialCond := some (.and (.and (.hasFact .qualifiesToReceiveBenefits) (.insurableHoursAtLeast 600)) (.or (.hasFact .caringForNewbornChild) (.hasFact .caringForChildPlacedForAdoption)))
}

def rule_EIA_23_ELECT : Rule := {
  id := "EIA-23-ELECT"
  provision := "23(1.1)"
  sectionLabel := "23"
  kind := .duty
  actor := "a claimant claiming parental benefits under section 23"
  statement := "Standard vs extended parental election: in a s. 23 claim, the claimant shall elect either standard parental weeks under subpara. 12(3)(b)(i) (35 weeks at 55% rate) or extended parental weeks under subpara. 12(3)(b)(ii) (61 weeks at 33% rate) (prose conditions marked debt)."
  conditions := [
    "Claimant makes a claim for parental benefits under section 23",
  ]
  overrides := []
  quote := "In a claim for benefits made under this section, a claimant shall elect the maximum number of weeks referred to in either subparagraph 12(3)(b)(i) or (ii) for which benefits may be paid."
  eiSpecialCond := some (.hasFact .makesParentalClaimUnderS23)
}

def rule_EIA_23_IRREV : Rule := {
  id := "EIA-23-IRREV"
  provision := "23(1.2)"
  sectionLabel := "23"
  kind := .prohibition
  actor := "a claimant who has made a parental election"
  statement := "Irrevocability of parental election: the s. 23(1.1) election is irrevocable once benefits are paid under section 23 or section 152.05 (self-employed parental, named gap) in respect of the same child or children (prose conditions marked debt)."
  conditions := [
    "Benefits have been paid under section 23 or section 152.05 for the same child or children",
  ]
  overrides := []
  quote := "The election is irrevocable once benefits are paid under this section or under section 152.05 in respect of the same child or children."
  eiSpecialCond := some (.or (.hasFact .parentalBenefitsPaidUnderS23ForSameChild) (.hasFact .parentalBenefitsPaidUnderS152_05ForSameChild))
}

def rule_EIA_23_FIRST : Rule := {
  id := "EIA-23-FIRST"
  provision := "23(1.3)"
  sectionLabel := "23"
  kind := .duty
  actor := "both claimants (or the claimant and the Part VII.1 individual) claiming parental benefits for the same child(ren)"
  statement := "First-to-elect binding rule: where two major attachment claimants claim under s. 23 (or one under s. 23 and one under s. 152.05, named gap) for the same child(ren), the standard/extended election made by the first claimant to make a claim is binding on both (prose conditions marked debt)."
  conditions := [
    "Two claimants claim parental benefits under s. 23 (or s. 23 and s. 152.05) for the same child(ren)",
  ]
  overrides := []
  quote := "the election made under subsection (1.1) or 152.05(1.1) by the first claimant or individual, as the case may be, to make a claim for benefits under this section or under section 152.05 is binding on both claimants or on the claimant and the individual."
  eiSpecialCond := some (.or (.hasFact .twoMajorAttachmentClaimantsUnderS23ForSameChild) (.and (.hasFact .majorAttachmentClaimantUnderS23ForSameChild) (.hasFact .individualClaimUnderS152_05ForSameChild)))
}

def rule_EIA_23_2 : Rule := {
  id := "EIA-23-2"
  provision := "23(2)"
  sectionLabel := "23"
  kind := .definition
  actor := "the Act"
  statement := "Parental benefit window: subject to section 12, parental benefits are payable for each week of unemployment in the period (a) starting with the week of birth or actual adoption placement, and (b) ending 52 weeks after that week (extended to 78 weeks for extended parental election under s. 23(3.21), named gap)."
  conditions := []
  overrides := [
    { kind := .subjectTo, target := "12(3)", targetEncoded := true, words := "Subject to section 12", note := "Yields to the parental week maximums in ss. 12(3)(b), 12(4)(b), and 12(4.01)." },
    { kind := .subjectTo, target := "12(4)", targetEncoded := true, words := "Subject to section 12", note := "" },
    { kind := .subjectTo, target := "12(4.01)", targetEncoded := true, words := "Subject to section 12", note := "" },
  ]
  quote := "Subject to section 12, benefits under this section are payable for each week of unemployment in the period (a) that begins with the week in which the child or children of the claimant are born or the child or children are actually placed with the claimant for the purpose of adoption; and (b) that ends 52 weeks after the week"
  amounts := [
    ("52 weeks standard parental benefit window", ⟨52, 1⟩),
  ]
}

def rule_EIA_23_4_STD : Rule := {
  id := "EIA-23-4-STD"
  provision := "23(4)"
  sectionLabel := "23"
  kind := .permission
  actor := "two claimants sharing standard parental benefits for the same child(ren)"
  statement := "Division of standard parental weeks: where two claimants claim standard parental benefits (s. 12(3)(b)(i) / s. 152.14(1)(b)(i)) for the same child(ren), weeks may be divided between them up to a combined maximum of 40 weeks, with each individual claimant capped at 35 weeks (so a single claimant cannot exceed 35), or per prescribed rules (EI Regulations, named gap) if they cannot agree. Part VII.1 cross-references (ss. 152.05, 152.14, ei-self-employed-fishing) are named gaps. Typed formula computes lesser(lesser(parent1Weeks, 35) + lesser(parent2Weeks, 35), 40) (prose conditions marked debt)."
  conditions := [
    "Two claimants claim parental benefits for the same child(ren) under standard election (subpara. 12(3)(b)(i))",
  ]
  overrides := []
  quote := "the weeks of benefits payable under this section, under section 152.05 or under both those sections may be divided between them up to a maximum of 40, if the maximum number of weeks that has been elected under subsection (1.1) or 152.05(1.1) is established under subparagraph 12(3)(b)(i) or 152.14(1)(b)(i),"
  formula := some (.lesser (.add (.lesser (.var "parent1Weeks") (.lit ⟨35, 1⟩)) (.lesser (.var "parent2Weeks") (.lit ⟨35, 1⟩))) (.lit ⟨40, 1⟩))
  amounts := [
    ("35 individual claimant standard parental cap (s. 12(3)(b)(i))", ⟨35, 1⟩),
    ("40 combined two-claimant standard parental cap", ⟨40, 1⟩),
  ]
  eiSpecialCond := some (.and (.or (.hasFact .twoMajorAttachmentClaimantsUnderS23ForSameChild) (.and (.hasFact .majorAttachmentClaimantUnderS23ForSameChild) (.hasFact .individualClaimUnderS152_05ForSameChild))) (.parentalElectionIs .standard))
}

def rule_EIA_23_4_EXT : Rule := {
  id := "EIA-23-4-EXT"
  provision := "23(4)"
  sectionLabel := "23"
  kind := .permission
  actor := "two claimants sharing extended parental benefits for the same child(ren)"
  statement := "Division of extended parental weeks: where two claimants claim extended parental benefits (s. 12(3)(b)(ii) / s. 152.14(1)(b)(ii)) for the same child(ren), weeks may be divided between them up to a combined maximum of 69 weeks, with each individual claimant capped at 61 weeks (so a single claimant cannot exceed 61), or per prescribed rules (EI Regulations, named gap) if they cannot agree. Part VII.1 cross-references (ss. 152.05, 152.14, ei-self-employed-fishing) are named gaps. Typed formula computes lesser(lesser(parent1Weeks, 61) + lesser(parent2Weeks, 61), 69) (prose conditions marked debt)."
  conditions := [
    "Two claimants claim parental benefits for the same child(ren) under extended election (subpara. 12(3)(b)(ii))",
  ]
  overrides := []
  quote := "or up to a maximum of 69, if that number of weeks is established under subparagraph 12(3)(b)(ii) or 152.14(1)(b)(ii)."
  formula := some (.lesser (.add (.lesser (.var "parent1Weeks") (.lit ⟨61, 1⟩)) (.lesser (.var "parent2Weeks") (.lit ⟨61, 1⟩))) (.lit ⟨69, 1⟩))
  amounts := [
    ("61 individual claimant extended parental cap (s. 12(3)(b)(ii))", ⟨61, 1⟩),
    ("69 combined two-claimant extended parental cap", ⟨69, 1⟩),
  ]
  eiSpecialCond := some (.and (.or (.hasFact .twoMajorAttachmentClaimantsUnderS23ForSameChild) (.and (.hasFact .majorAttachmentClaimantUnderS23ForSameChild) (.hasFact .individualClaimUnderS152_05ForSameChild))) (.parentalElectionIs .extended))
}

def rule_EIA_23_1_2 : Rule := {
  id := "EIA-23.1-2"
  provision := "23.1(2)"
  sectionLabel := "23.1"
  kind := .duty
  actor := "the Commission"
  statement := "Compassionate care benefits entitlement: despite section 18, but subject to section 23.1, benefits are payable to a major attachment claimant if a medical doctor or nurse practitioner certifies that (a) a family member has a serious medical condition with a significant risk of death within 26 weeks, and (b) the family member requires care or support of one or more family members. 'Family member' (regulations), subparas. (a)(i)-(iii) start-date triggers (partial coverage, referencing s. 10(4)/(5) in ei-regular-benefits), and medical-certificate standards are named gaps (prose conditions marked debt)."
  conditions := [
    "Claimant is a major attachment claimant",
    "Medical doctor or nurse practitioner certifies a serious medical condition with significant risk of death within 26 weeks and need for family care or support",
  ]
  overrides := [
    { kind := .notwithstanding, target := "18", targetEncoded := false, words := "Despite section 18", note := "Overrides section 18 availability-for-work disentitlement (encoded in ei-regular-benefits)." },
    { kind := .subjectTo, target := "23.1(4)", targetEncoded := true, words := "subject to this section", note := "Subject to the compassionate care window, shorter period, and week-division rules in s. 23.1." },
    { kind := .subjectTo, target := "23.1(5)", targetEncoded := true, words := "subject to this section", note := "" },
    { kind := .subjectTo, target := "23.1(8)", targetEncoded := true, words := "subject to this section", note := "" },
  ]
  quote := "Despite section 18, but subject to this section, benefits are payable to a major attachment claimant if a medical doctor or nurse practitioner has issued a certificate stating that (a) a family member of the claimant has a serious medical condition with a significant risk of death within 26 weeks"
  amounts := [
    ("26 weeks risk-of-death window for compassionate care", ⟨26, 1⟩),
  ]
  eiSpecialCond := some (.and (.and (.and (.and (.hasFact .qualifiesToReceiveBenefits) (.insurableHoursAtLeast 600)) (.certIssuedByDoctorOrNP)) (.hasFact .certifiesSignificantRiskOfDeathWithin26Weeks)) (.hasFact .certifiesFamilyCareOrSupportRequired))
}

def rule_EIA_23_1_4 : Rule := {
  id := "EIA-23.1-4"
  provision := "23.1(4)"
  sectionLabel := "23.1"
  kind := .definition
  actor := "the Act"
  statement := "Compassionate care benefit window: subject to section 12, benefits under s. 23.1 are payable for each week of unemployment in the period (a) starting on the Sunday of the week of first certificate issuance/certification/claim, and (b) ending at the earliest of the week of the family member's death, exhaustion of 26 weeks, or 52 weeks after the start week (s. 23.1(4)(b) details are partial coverage)."
  conditions := []
  overrides := [
    { kind := .subjectTo, target := "12(3)", targetEncoded := true, words := "Subject to section 12", note := "Yields to the 26-week compassionate care maximum in ss. 12(3)(d) and 12(4.1)." },
    { kind := .subjectTo, target := "12(4.1)", targetEncoded := true, words := "Subject to section 12", note := "" },
  ]
  quote := "Subject to section 12, benefits under this section are payable for each week of unemployment in the period (a) that begins with the first day of the week in which the following falls,"
  amounts := [
    ("52 weeks compassionate care benefit window (subpara. (4)(b)(iii))", ⟨52, 1⟩),
  ]
}

def rule_EIA_23_1_5 : Rule := {
  id := "EIA-23.1-5"
  provision := "23.1(5)"
  sectionLabel := "23.1"
  kind := .applicationGate
  actor := "the Act"
  statement := "Prescribed shorter compassionate care period: if a shorter period is prescribed by regulation (named gap), (a) the s. 23.1(2) medical certificate must state a significant risk of death within that shorter period, and (b) that shorter period applies for subpara. 23.1(4)(b)(iii) (prose conditions marked debt)."
  conditions := [
    "A shorter period is prescribed for the purposes of section 23.1",
  ]
  overrides := [
    { kind := .subjectTo, target := "23.1(2)", targetEncoded := true, words := "the certificate referred to in subsection (2) must state that the family member has a serious medical condition with a significant risk of death within that period", note := "Replaces the 26-week risk-of-death period in s. 23.1(2) when a shorter period is prescribed." },
    { kind := .subjectTo, target := "23.1(4)", targetEncoded := true, words := "that period applies for the purposes of subparagraph (4)(b)(iii)", note := "Replaces the 52-week window in s. 23.1(4)(b)(iii) when a shorter period is prescribed." },
  ]
  quote := "If a shorter period is prescribed for the purposes of this section, (a) the certificate referred to in subsection (2) must state that the family member has a serious medical condition with a significant risk of death within that period; and (b) that period applies for the purposes of subparagraph (4)(b)(iii)."
  eiSpecialCond := some (.hasFact .shorterCompassionateCarePeriodPrescribed)
}

def rule_EIA_23_1_8 : Rule := {
  id := "EIA-23.1-8"
  provision := "23.1(8)"
  sectionLabel := "23.1"
  kind := .permission
  actor := "claimants sharing compassionate care benefits for the same family member"
  statement := "Division of compassionate care weeks: where two or more claimants claim under s. 23.1 (or s. 152.06, named gap) for the same family member, remaining weeks up to a combined maximum of 26 weeks may be divided as agreed (or per prescribed rules if unable to agree, s. 23.1(9), named gap). Typed formula computes lesser(claimant1Weeks + claimant2Weeks, 26) (2-claimant formula projection; 3+ claimant sharing is a named modeling limit; prose conditions marked debt)."
  conditions := [
    "Multiple claimants claim compassionate care benefits under s. 23.1 or s. 152.06 for the same family member",
  ]
  overrides := []
  quote := "any remaining weeks of benefits payable under this section, under section 152.06 or under both those sections, up to a maximum of 26 weeks, may be divided in the manner agreed to by those claimants."
  formula := some (.lesser (.add (.var "claimant1Weeks") (.var "claimant2Weeks")) (.lit ⟨26, 1⟩))
  amounts := [
    ("26 maximum shared compassionate care weeks", ⟨26, 1⟩),
  ]
  eiSpecialCond := some (.and (.hasFact .claimsCompassionateCareUnderS23_1) (.or (.hasFact .otherClaimsCompassionateCareUnderS23_1ForSameMember) (.hasFact .otherClaimsCompassionateCareUnderS152_06ForSameMember)))
}

def rule_EIA_23_2_1 : Rule := {
  id := "EIA-23.2-1"
  provision := "23.2(1)"
  sectionLabel := "23.2"
  kind := .duty
  actor := "the Commission"
  statement := "Critically ill child caregiver entitlement: despite section 18, but subject to section 23.2, benefits are payable to a major attachment claimant who is a family member of a critically ill child (defined by regulation, named gap) to care for or support that child if a medical doctor or nurse practitioner certifies (a) the child is critically ill and requires family care/support, and (b) the period care/support is required (prose conditions marked debt)."
  conditions := [
    "Claimant is a major attachment claimant and family member of a critically ill child",
    "Medical doctor or nurse practitioner certifies critical illness, need for care/support, and required period",
  ]
  overrides := [
    { kind := .notwithstanding, target := "18", targetEncoded := false, words := "Despite section 18", note := "Overrides section 18 availability-for-work disentitlement (encoded in ei-regular-benefits)." },
    { kind := .subjectTo, target := "23.2(3)", targetEncoded := true, words := "subject to this section", note := "Subject to the critically ill child practitioner, window, waiting-period deferral, and week-division rules in s. 23.2." },
    { kind := .subjectTo, target := "23.2(2)", targetEncoded := true, words := "subject to this section", note := "" },
    { kind := .subjectTo, target := "23.2(6)", targetEncoded := true, words := "subject to this section", note := "" },
    { kind := .subjectTo, target := "23.2(8)", targetEncoded := true, words := "subject to this section", note := "" },
  ]
  quote := "Despite section 18, but subject to this section, benefits are payable to a major attachment claimant who is a family member of a critically ill child in order to care for or support that child, if a medical doctor or nurse practitioner has issued a certificate that"
  eiSpecialCond := some (.and (.and (.and (.and (.and (.and (.hasFact .qualifiesToReceiveBenefits) (.insurableHoursAtLeast 600)) (.hasFact .isFamilyMemberOfCriticallyIllChild)) (.hasFact .toCareOrSupportCriticallyIllChild)) (.certIssuedByDoctorOrNP)) (.hasFact .certifiesChildCriticallyIllAndNeedsCare)) (.hasFact .certSetsOutRequiredCarePeriod))
}

def rule_EIA_23_2_2 : Rule := {
  id := "EIA-23.2-2"
  provision := "23.2(2)"
  sectionLabel := "23.2"
  kind := .permission
  actor := "a member of a prescribed class of medical practitioners"
  statement := "Prescribed medical practitioner certificate (child): in circumstances set out in the regulations (named gap), the s. 23.2(1) certificate may be issued by a member of a prescribed class of medical practitioners (prose conditions marked debt)."
  conditions := [
    "Prescribed regulatory circumstances apply",
  ]
  overrides := []
  quote := "In the circumstances set out in the regulations, the certificate referred to in subsection (1) may be issued by a member of a prescribed class of medical practitioners."
  eiSpecialCond := some (.hasFact .prescribedCircumstancesForChildCert)
}

def rule_EIA_23_2_3 : Rule := {
  id := "EIA-23.2-3"
  provision := "23.2(3)"
  sectionLabel := "23.2"
  kind := .definition
  actor := "the Act"
  statement := "Critically ill child benefit window: subject to section 12, benefits under s. 23.2 are payable for each week of unemployment in the period (a) starting on the Sunday of the week of first certificate issuance/certification, and (b) ending at the earliest of the child's death, exhaustion of 35 weeks, or 52 weeks after the start week (para. (b) details are partial coverage)."
  conditions := []
  overrides := [
    { kind := .subjectTo, target := "12(3)", targetEncoded := true, words := "Subject to section 12", note := "Yields to the 35-week critically ill child maximum in s. 12(3)(e)." },
  ]
  quote := "Subject to section 12, benefits under this section are payable for each week of unemployment in the period (a) that begins on the first day of the week in which either of the following falls:"
  amounts := [
    ("52 weeks critically ill child benefit window (subpara. (3)(b)(iii))", ⟨52, 1⟩),
  ]
}

def rule_EIA_23_2_6 : Rule := {
  id := "EIA-23.2-6"
  provision := "23.2(6)"
  sectionLabel := "23.2"
  kind := .permission
  actor := "a claimant claiming critically ill child benefits under section 23.2"
  statement := "Waiting-period deferral (critically ill child): a claimant under s. 23.2 may have their s. 13 waiting period deferred until another claim in the same benefit period if (a) another claimant for the same child (under s. 23.2 or s. 152.061, named gap) during the s. 23.2(3) period has served or is serving the waiting period, (b) another claimant claiming at the same time elects to serve it, or (c) the claimant or another claimant for the same child meets prescribed requirements (EI Regulations, named gap; prose conditions marked debt)."
  conditions := [
    "Either (a) another claimant for the same child under s. 23.2 or s. 152.061 during the s. 23.2(3) period has served/is serving the waiting period, (b) another claimant claiming at the same time elects to serve it, or (c) the claimant or another claimant meets prescribed requirements",
  ]
  overrides := [
    { kind := .exception, target := "13", targetEncoded := false, words := "may have their waiting period deferred until they make another claim for benefits in the same benefit period", note := "Defers the mandatory 1-week waiting period under section 13 (encoded in ei-regular-benefits) when another caregiver serves it." },
  ]
  quote := "A claimant who makes a claim for benefits under this section may have their waiting period deferred until they make another claim for benefits in the same benefit period if"
  eiSpecialCond := some (.and (.hasFact .claimsCriticallyIllChildUnderS23_2) (.or (.or (.hasFact .otherChildClaimantServedOrServingWaitingPeriod) (.hasFact .concurrentChildClaimantElectsWaitingPeriod)) (.hasFact .childClaimantMeetsPrescribedWaitingDeferral)))
}

def rule_EIA_23_2_8 : Rule := {
  id := "EIA-23.2-8"
  provision := "23.2(8)"
  sectionLabel := "23.2"
  kind := .permission
  actor := "claimants sharing critically ill child benefits for the same child"
  statement := "Division of critically ill child weeks: where multiple claimants claim under s. 23.2 (or s. 152.061, named gap) for the same child, remaining weeks up to a combined maximum of 35 weeks may be divided as agreed, or per prescribed rules (EI Regulations, named gap) if they cannot agree. Typed formula computes lesser(claimant1Weeks + claimant2Weeks, 35) (2-claimant formula projection; 3+ claimant sharing is a named modeling limit; prose conditions marked debt)."
  conditions := [
    "Multiple claimants claim critically ill child benefits under s. 23.2 or s. 152.061 for the same child",
  ]
  overrides := []
  quote := "any remaining weeks of benefits payable under this section, under section 152.061 or under both those sections, up to a maximum of 35 weeks, may be divided in the manner agreed to by those claimants."
  formula := some (.lesser (.add (.var "claimant1Weeks") (.var "claimant2Weeks")) (.lit ⟨35, 1⟩))
  amounts := [
    ("35 maximum shared critically ill child weeks", ⟨35, 1⟩),
  ]
  eiSpecialCond := some (.and (.hasFact .claimsCriticallyIllChildUnderS23_2) (.or (.hasFact .otherClaimsCriticallyIllChildUnderS23_2ForSameChild) (.hasFact .otherClaimsCriticallyIllChildUnderS152_061ForSameChild)))
}

def rule_EIA_23_3_1 : Rule := {
  id := "EIA-23.3-1"
  provision := "23.3(1)"
  sectionLabel := "23.3"
  kind := .duty
  actor := "the Commission"
  statement := "Critically ill adult caregiver entitlement: despite section 18, but subject to section 23.3, benefits are payable to a major attachment claimant who is a family member of a critically ill adult (defined by regulation, named gap) to care for or support that adult if a medical doctor or nurse practitioner certifies (a) the adult is critically ill and requires family care/support, and (b) the period care/support is required (prose conditions marked debt)."
  conditions := [
    "Claimant is a major attachment claimant and family member of a critically ill adult",
    "Medical doctor or nurse practitioner certifies critical illness, need for care/support, and required period",
  ]
  overrides := [
    { kind := .notwithstanding, target := "18", targetEncoded := false, words := "Despite section 18", note := "Overrides section 18 availability-for-work disentitlement (encoded in ei-regular-benefits)." },
    { kind := .subjectTo, target := "23.3(3)", targetEncoded := true, words := "subject to this section", note := "Subject to the critically ill adult practitioner, window, week-division, and compassionate-care exclusivity rules in s. 23.3." },
    { kind := .subjectTo, target := "23.3(2)", targetEncoded := true, words := "subject to this section", note := "" },
    { kind := .subjectTo, target := "23.3(6)", targetEncoded := true, words := "subject to this section", note := "" },
    { kind := .subjectTo, target := "23.3(8)", targetEncoded := true, words := "subject to this section", note := "" },
  ]
  quote := "Despite section 18, but subject to this section, benefits are payable to a major attachment claimant who is a family member of a critically ill adult, in order to care for or support that adult, if a medical doctor or nurse practitioner has issued a certificate that"
  eiSpecialCond := some (.and (.and (.and (.and (.and (.and (.hasFact .qualifiesToReceiveBenefits) (.insurableHoursAtLeast 600)) (.hasFact .isFamilyMemberOfCriticallyIllAdult)) (.hasFact .toCareOrSupportCriticallyIllAdult)) (.certIssuedByDoctorOrNP)) (.hasFact .certifiesAdultCriticallyIllAndNeedsCare)) (.hasFact .certSetsOutRequiredCarePeriod))
}

def rule_EIA_23_3_2 : Rule := {
  id := "EIA-23.3-2"
  provision := "23.3(2)"
  sectionLabel := "23.3"
  kind := .permission
  actor := "a member of a prescribed class of medical practitioners"
  statement := "Prescribed medical practitioner certificate (adult): in circumstances set out in the regulations (named gap), the s. 23.3(1) certificate may be issued by a member of a prescribed class of medical practitioners (prose conditions marked debt)."
  conditions := [
    "Prescribed regulatory circumstances apply",
  ]
  overrides := []
  quote := "In the circumstances set out in the regulations, the certificate referred to in subsection (1) may be issued by a member of a prescribed class of medical practitioners."
  eiSpecialCond := some (.hasFact .prescribedCircumstancesForAdultCert)
}

def rule_EIA_23_3_3 : Rule := {
  id := "EIA-23.3-3"
  provision := "23.3(3)"
  sectionLabel := "23.3"
  kind := .definition
  actor := "the Act"
  statement := "Critically ill adult benefit window: subject to section 12, benefits under s. 23.3 are payable for each week of unemployment in the period (a) starting on the Sunday of the week of first certificate issuance/certification, and (b) ending at the earliest of the adult's death, exhaustion of 15 weeks, or 52 weeks after the start week (para. (b) details are partial coverage)."
  conditions := []
  overrides := [
    { kind := .subjectTo, target := "12(3)", targetEncoded := true, words := "Subject to section 12", note := "Yields to the 15-week critically ill adult maximum in s. 12(3)(f)." },
  ]
  quote := "Subject to section 12, benefits under this section are payable for each week of unemployment in the period (a) that begins on the first day of the week in which either of the following falls:"
  amounts := [
    ("52 weeks critically ill adult benefit window (subpara. (3)(b)(iii))", ⟨52, 1⟩),
  ]
}

def rule_EIA_23_3_6 : Rule := {
  id := "EIA-23.3-6"
  provision := "23.3(6)"
  sectionLabel := "23.3"
  kind := .permission
  actor := "claimants sharing critically ill adult benefits for the same adult"
  statement := "Division of critically ill adult weeks: where multiple claimants claim under s. 23.3 (or s. 152.062, named gap) for the same adult, remaining weeks up to a combined maximum of 15 weeks may be divided as agreed, or per prescribed rules (EI Regulations, named gap) if they cannot agree. Typed formula computes lesser(claimant1Weeks + claimant2Weeks, 15) (2-claimant formula projection; 3+ claimant sharing is a named modeling limit; prose conditions marked debt)."
  conditions := [
    "Multiple claimants claim critically ill adult benefits under s. 23.3 or s. 152.062 for the same adult",
  ]
  overrides := []
  quote := "any remaining weeks of benefits payable under this section, under section 152.062 or under both those sections, up to a maximum of 15 weeks, may be divided in the manner agreed to by those claimants."
  formula := some (.lesser (.add (.var "claimant1Weeks") (.var "claimant2Weeks")) (.lit ⟨15, 1⟩))
  amounts := [
    ("15 maximum shared critically ill adult weeks", ⟨15, 1⟩),
  ]
  eiSpecialCond := some (.and (.hasFact .claimsCriticallyIllAdultUnderS23_3) (.or (.hasFact .otherClaimsCriticallyIllAdultUnderS23_3ForSameAdult) (.hasFact .otherClaimsCriticallyIllAdultUnderS152_062ForSameAdult)))
}

def rule_EIA_23_3_8 : Rule := {
  id := "EIA-23.3-8"
  provision := "23.3(8)"
  sectionLabel := "23.3"
  kind := .prohibition
  actor := "a claimant"
  statement := "Non-overlap with compassionate care: compassionate care benefits under section 23.1 (or s. 152.06, named gap) are not payable in respect of an adult during a critically ill adult benefit window established under s. 23.3(3) (or s. 152.062(3), named gap) for that adult (prose conditions marked debt)."
  conditions := [
    "A critically ill adult benefit window under s. 23.3(3) or s. 152.062(3) is established for the adult",
  ]
  overrides := [
    { kind := .exception, target := "23.1(2)", targetEncoded := true, words := "Benefits under section 23.1 or 152.06 are not payable in respect of an adult during the period referred to in subsection (3)", note := "Bars overlapping compassionate care benefits under s. 23.1 (and Part VII.1 s. 152.06) during an active s. 23.3 critically ill adult window." },
    { kind := .exception, target := "152.06", targetEncoded := false, words := "Benefits under section 23.1 or 152.06 are not payable in respect of an adult during the period referred to in subsection (3)", note := "" },
  ]
  quote := "Benefits under section 23.1 or 152.06 are not payable in respect of an adult during the period referred to in subsection (3) or 152.062(3) that is established in respect of that adult."
  eiSpecialCond := some (.or (.hasFact .withinCriticallyIllAdultPeriodUnderS23_3_3) (.hasFact .withinCriticallyIllAdultPeriodUnderS152_062_3))
}

def rule_EIA_24_1 : Rule := {
  id := "EIA-24-1"
  provision := "24(1)"
  sectionLabel := "24"
  kind := .power
  actor := "the Commission (with Governor in Council approval)"
  statement := "Work-sharing benefit regulations: the Commission may, with Governor in Council approval, make regulations providing for work-sharing benefits to qualified claimants employed under a Commission-approved work-sharing agreement (defining work-sharing employment, maximum weeks, payment method, and benefit rate; paras. (e)-(i) are partial coverage). Regulatory work-sharing scheme is a named gap (prose conditions marked debt)."
  conditions := [
    "Governor in Council approves the regulations",
    "Claimants are qualified under the Act and employed under an approved work-sharing agreement",
  ]
  overrides := []
  quote := "The Commission may, with the approval of the Governor in Council, make regulations providing for the payment of work-sharing benefits to claimants who are qualified to receive benefits under this Act and are employed under a work-sharing agreement that has been approved for the purposes of this section by special or general direction of the Commission,"
  eiSpecialCond := some (.and (.and (.hasFact .governorInCouncilApprovesRegulations) (.hasFact .qualifiesToReceiveBenefits)) (.hasFact .employedUnderApprovedWorkSharingAgreement))
}

def rule_EIA_153_1_1 : Rule := {
  id := "EIA-153.1-1"
  provision := "153.1(1)"
  sectionLabel := "153.1"
  kind := .duty
  actor := "the Commission (with Governor in Council approval)"
  statement := "Part VIII.1 alternate access to special benefits: despite anything in the Act, the Commission shall, with Governor in Council approval, make regulations establishing a scheme ensuring special benefits are provided to insured persons with at least 600 hours of insurable employment in their qualifying period who do not qualify under section 7 (e.g. in low-unemployment regions where s. 7(2) requires >600 hours; paras. (a)-(b) are partial coverage). Regulatory scheme (EI Regulations) and ss. 153.1(2)-(3) are named gaps (prose conditions marked debt)."
  conditions := [
    "Governor in Council approves the regulations",
    "Insured person has at least 600 hours of insurable employment in their qualifying period",
    "Insured person does not qualify under section 7",
  ]
  overrides := [
    { kind := .notwithstanding, target := "anything in this Act", targetEncoded := false, words := "Despite anything in this Act", note := "Overrides section 7 qualification threshold (e.g. 630-700 hours) to guarantee 600-hour alternate access to special benefits." },
  ]
  quote := "Despite anything in this Act, the Commission shall, with the approval of the Governor in Council, make any regulations it considers necessary respecting the establishment and operation of a scheme to ensure that special benefits are provided to insured persons who have at least 600 hours of insurable employment in their qualifying period but who do not qualify to receive benefits under section 7,"
  amounts := [
    ("600 minimum insurable hours for Part VIII.1 special-benefits alternate access", ⟨600, 1⟩),
  ]
  eiSpecialCond := some (.and (.and (.and (.hasFact .governorInCouncilApprovesRegulations) (.hasFact .isInsuredPerson)) (.insurableHoursAtLeast 600)) (.not (.hasFact .qualifiesUnderS7)))
}

def rules : List Rule := [rule_EIA_12_3, rule_EIA_12_4, rule_EIA_12_4_01, rule_EIA_12_4_1, rule_EIA_21_1, rule_EIA_21_2, rule_EIA_21_3, rule_EIA_22_1, rule_EIA_22_2, rule_EIA_22_3, rule_EIA_22_5, rule_EIA_22_6, rule_EIA_23_1, rule_EIA_23_ELECT, rule_EIA_23_IRREV, rule_EIA_23_FIRST, rule_EIA_23_2, rule_EIA_23_4_STD, rule_EIA_23_4_EXT, rule_EIA_23_1_2, rule_EIA_23_1_4, rule_EIA_23_1_5, rule_EIA_23_1_8, rule_EIA_23_2_1, rule_EIA_23_2_2, rule_EIA_23_2_3, rule_EIA_23_2_6, rule_EIA_23_2_8, rule_EIA_23_3_1, rule_EIA_23_3_2, rule_EIA_23_3_3, rule_EIA_23_3_6, rule_EIA_23_3_8, rule_EIA_24_1, rule_EIA_153_1_1]

def eiSpecialBenefitsRules : List Rule := rules

theorem ids_unique : idsUnique rules = true := by decide
theorem sections_exist : sectionsExist sectionLabels rules = true := by decide
theorem provisions_match_sections : provisionsMatchSections rules = true := by decide
theorem quotes_present : quotesPresent rules = true := by decide
theorem overrides_resolve : overridesResolve rules = true := by decide
theorem def_links_resolve : defLinksResolve definitionIds rules = true := by decide
theorem combo_edge_1 : edgeExists rules "EIA-12-4-1" "23.1(2)" .notwithstanding = true := by decide
theorem combo_edge_2 : edgeExists rules "EIA-22-1" "22(2)" .subjectTo = true := by decide
theorem combo_edge_3 : edgeExists rules "EIA-22-1" "22(3)" .subjectTo = true := by decide
theorem combo_edge_4 : edgeExists rules "EIA-22-1" "22(5)" .subjectTo = true := by decide
theorem combo_edge_5 : edgeExists rules "EIA-22-1" "22(6)" .subjectTo = true := by decide
theorem combo_edge_6 : edgeExists rules "EIA-22-2" "12(3)" .subjectTo = true := by decide
theorem combo_edge_7 : edgeExists rules "EIA-22-2" "12(4)" .subjectTo = true := by decide
theorem combo_edge_8 : edgeExists rules "EIA-23-1" "23(2)" .subjectTo = true := by decide
theorem combo_edge_9 : edgeExists rules "EIA-23-1" "23(1.1)" .subjectTo = true := by decide
theorem combo_edge_10 : edgeExists rules "EIA-23-1" "23(1.2)" .subjectTo = true := by decide

/-! ## Golden cases and worked fact-pattern theorems (kernel-checked by decide) -/

private def evalRule (r : Rule) (env : List (String × Amount)) : Option Amount :=
  r.formula.map (evalExpr env)

private def isEq (a : Option Amount) (b : Amount) : Bool :=
  match a with
  | some x => amountEq x b
  | none => false

-- 1. s. 23(4) standard parental: single parent requesting 40 weeks is capped at 35
theorem golden_23_4_std_single_parent :
    isEq (evalRule rule_EIA_23_4_STD [("parent1Weeks", ⟨40, 1⟩), ("parent2Weeks", ⟨0, 1⟩)]) ⟨35, 1⟩ = true := by
  decide

-- 2. s. 23(4) standard parental: two parents splitting 35 + 5 = 40 weeks (full sharing bonus)
theorem golden_23_4_std_two_parents_40 :
    isEq (evalRule rule_EIA_23_4_STD [("parent1Weeks", ⟨35, 1⟩), ("parent2Weeks", ⟨5, 1⟩)]) ⟨40, 1⟩ = true := by
  decide

-- 3. s. 23(4) standard parental: two parents requesting 30 + 20 = 50 -> capped at 40
theorem golden_23_4_std_capped_at_40 :
    isEq (evalRule rule_EIA_23_4_STD [("parent1Weeks", ⟨30, 1⟩), ("parent2Weeks", ⟨20, 1⟩)]) ⟨40, 1⟩ = true := by
  decide

-- 4. s. 23(4) extended parental: single parent requesting 69 weeks is capped at 61
theorem golden_23_4_ext_single_parent :
    isEq (evalRule rule_EIA_23_4_EXT [("parent1Weeks", ⟨69, 1⟩), ("parent2Weeks", ⟨0, 1⟩)]) ⟨61, 1⟩ = true := by
  decide

-- 5. s. 23(4) extended parental: two parents splitting 61 + 8 = 69 weeks (full sharing bonus)
theorem golden_23_4_ext_two_parents_69 :
    isEq (evalRule rule_EIA_23_4_EXT [("parent1Weeks", ⟨61, 1⟩), ("parent2Weeks", ⟨8, 1⟩)]) ⟨69, 1⟩ = true := by
  decide

-- 6. s. 23.1(8) compassionate care: two claimants sharing 14 + 12 = 26 weeks
theorem golden_23_1_8_comp_care_26 :
    isEq (evalRule rule_EIA_23_1_8 [("claimant1Weeks", ⟨14, 1⟩), ("claimant2Weeks", ⟨12, 1⟩)]) ⟨26, 1⟩ = true := by
  decide

-- 7. s. 23.1(8) compassionate care: two claimants requesting 20 + 20 -> capped at 26
theorem golden_23_1_8_comp_care_capped :
    isEq (evalRule rule_EIA_23_1_8 [("claimant1Weeks", ⟨20, 1⟩), ("claimant2Weeks", ⟨20, 1⟩)]) ⟨26, 1⟩ = true := by
  decide

-- 8. s. 23.2(8) critically ill child: two claimants sharing 20 + 15 = 35 weeks
theorem golden_23_2_8_child_35 :
    isEq (evalRule rule_EIA_23_2_8 [("claimant1Weeks", ⟨20, 1⟩), ("claimant2Weeks", ⟨15, 1⟩)]) ⟨35, 1⟩ = true := by
  decide

-- 9. s. 23.2(8) critically ill child: two claimants requesting 25 + 25 -> capped at 35
theorem golden_23_2_8_child_capped :
    isEq (evalRule rule_EIA_23_2_8 [("claimant1Weeks", ⟨25, 1⟩), ("claimant2Weeks", ⟨25, 1⟩)]) ⟨35, 1⟩ = true := by
  decide

-- 10. s. 23.3(6) critically ill adult: two claimants requesting 10 + 10 -> capped at 15
theorem golden_23_3_6_adult_capped :
    isEq (evalRule rule_EIA_23_3_6 [("claimant1Weeks", ⟨10, 1⟩), ("claimant2Weeks", ⟨10, 1⟩)]) ⟨15, 1⟩ = true := by
  decide

-- Worked Fact Pattern 1: Standard parental sharing bonus equals exactly 5 weeks (40 - 35)
theorem fact_pattern_std_parental_bonus_5 :
    let shared := (evalRule rule_EIA_23_4_STD [("parent1Weeks", ⟨35, 1⟩), ("parent2Weeks", ⟨5, 1⟩)]).getD ⟨0, 1⟩
    let single := (evalRule rule_EIA_23_4_STD [("parent1Weeks", ⟨40, 1⟩), ("parent2Weeks", ⟨0, 1⟩)]).getD ⟨0, 1⟩
    amountEq (amountSub shared single) ⟨5, 1⟩ = true := by
  decide

-- Worked Fact Pattern 2: Extended parental sharing bonus equals exactly 8 weeks (69 - 61)
theorem fact_pattern_ext_parental_bonus_8 :
    let shared := (evalRule rule_EIA_23_4_EXT [("parent1Weeks", ⟨61, 1⟩), ("parent2Weeks", ⟨8, 1⟩)]).getD ⟨0, 1⟩
    let single := (evalRule rule_EIA_23_4_EXT [("parent1Weeks", ⟨69, 1⟩), ("parent2Weeks", ⟨0, 1⟩)]).getD ⟨0, 1⟩
    amountEq (amountSub shared single) ⟨8, 1⟩ = true := by
  decide

-- Worked Fact Pattern 3: Critically ill child max (35) exceeds critically ill adult max (15) by 20 weeks
theorem fact_pattern_child_vs_adult_caregiver_gap :
    let childMax := (evalRule rule_EIA_23_2_8 [("claimant1Weeks", ⟨35, 1⟩), ("claimant2Weeks", ⟨0, 1⟩)]).getD ⟨0, 1⟩
    let adultMax := (evalRule rule_EIA_23_3_6 [("claimant1Weeks", ⟨15, 1⟩), ("claimant2Weeks", ⟨0, 1⟩)]).getD ⟨0, 1⟩
    amountEq (amountSub childMax adultMax) ⟨20, 1⟩ = true := by
  decide

/-! ## Lifted condition theorems (Lift claim #814, Stage 4a / Stage 7, kernel-checked by decide) -/

/-- Evaluate a rule's lifted `EiSpecialCond` against a concrete `EiSpecialClaimant`. -/
def eiSpecialCondHolds (r : Rule) (c : EiSpecialClaimant) : Bool :=
  match r.eiSpecialCond with
  | some cond => evalEiSpecialCond c cond
  | none => false

-- Structural guarantee: every conditional rule in ei-special-benefits is lifted (0 prose debt)
theorem all_conditional_rules_lifted :
    rules.all (fun r => r.conditions.isEmpty || r.eiSpecialCond.isSome) = true := by
  decide

-- 1. EIA-12-4-01 (s. 12(4.01)): Part I + Part VII.1 combined parental maximum
theorem cond_eis_12_4_01_both_parts :
    eiSpecialCondHolds rule_EIA_12_4_01 { facts := [.partIParentalClaimForSameChild, .partVII1ParentalClaimForSameChild] } = true := by
  decide

theorem cond_eis_12_4_01_missing_part_i :
    eiSpecialCondHolds rule_EIA_12_4_01 { facts := [.partVII1ParentalClaimForSameChild] } = false := by
  decide

theorem cond_eis_12_4_01_missing_part_vii1 :
    eiSpecialCondHolds rule_EIA_12_4_01 { facts := [.partIParentalClaimForSameChild] } = false := by
  decide

-- 2. EIA-21-1 (s. 21(1)): minor attachment sickness disentitlement (599 vs 600 hours boundary + all conjuncts)
theorem cond_eis_21_1_minor_attachment_disentitled :
    eiSpecialCondHolds rule_EIA_21_1 { insurableHours := 599, facts := [.qualifiesToReceiveBenefits, .ceasedWorkForIllnessInjuryOrQuarantine, .unableToWorkForThatReason] } = true := by
  decide

theorem cond_eis_21_1_major_attachment_600h_not_disentitled :
    eiSpecialCondHolds rule_EIA_21_1 { insurableHours := 600, facts := [.qualifiesToReceiveBenefits, .ceasedWorkForIllnessInjuryOrQuarantine, .unableToWorkForThatReason] } = false := by
  decide

theorem cond_eis_21_1_not_qualified :
    eiSpecialCondHolds rule_EIA_21_1 { insurableHours := 599, facts := [.ceasedWorkForIllnessInjuryOrQuarantine, .unableToWorkForThatReason] } = false := by
  decide

theorem cond_eis_21_1_did_not_cease_for_illness :
    eiSpecialCondHolds rule_EIA_21_1 { insurableHours := 599, facts := [.qualifiesToReceiveBenefits, .unableToWorkForThatReason] } = false := by
  decide

theorem cond_eis_21_1_no_longer_unable :
    eiSpecialCondHolds rule_EIA_21_1 { insurableHours := 599, facts := [.qualifiesToReceiveBenefits, .ceasedWorkForIllnessInjuryOrQuarantine] } = false := by
  decide

-- 3. EIA-21-2 (s. 21(2)): provincial sickness benefit offset
theorem cond_eis_21_2_both_payable :
    eiSpecialCondHolds rule_EIA_21_2 { facts := [.sicknessBenefitsPayableUnderAct, .provincialSicknessBenefitsPayable] } = true := by
  decide

theorem cond_eis_21_2_no_ei_sickness :
    eiSpecialCondHolds rule_EIA_21_2 { facts := [.provincialSicknessBenefitsPayable] } = false := by
  decide

theorem cond_eis_21_2_no_provincial_sickness :
    eiSpecialCondHolds rule_EIA_21_2 { facts := [.sicknessBenefitsPayableUnderAct] } = false := by
  decide

-- 4. EIA-21-3 (s. 21(3)): employer reduced-premium wage-loss plan deduction (sickness; s. 19(3) priority carried on subjectTo override edge)
theorem cond_eis_21_3_deduction_applies :
    eiSpecialCondHolds rule_EIA_21_3 { facts := [.sicknessBenefitsPayableForWeek, .employerReducedPremiumPlanPayableForWeek] } = true := by
  decide

theorem cond_eis_21_3_no_sickness_payable :
    eiSpecialCondHolds rule_EIA_21_3 { facts := [.employerReducedPremiumPlanPayableForWeek] } = false := by
  decide

theorem cond_eis_21_3_no_employer_plan :
    eiSpecialCondHolds rule_EIA_21_3 { facts := [.sicknessBenefitsPayableForWeek] } = false := by
  decide

-- 5. EIA-22-1 (s. 22(1)): maternity benefits entitlement
theorem cond_eis_22_1_major_attachment_pregnant :
    eiSpecialCondHolds rule_EIA_22_1 { insurableHours := 600, facts := [.qualifiesToReceiveBenefits, .provesPregnancy] } = true := by
  decide

theorem cond_eis_22_1_hours_599_fails :
    eiSpecialCondHolds rule_EIA_22_1 { insurableHours := 599, facts := [.qualifiesToReceiveBenefits, .provesPregnancy] } = false := by
  decide

theorem cond_eis_22_1_not_qualified_fails :
    eiSpecialCondHolds rule_EIA_22_1 { insurableHours := 600, facts := [.provesPregnancy] } = false := by
  decide

theorem cond_eis_22_1_no_pregnancy_proof_fails :
    eiSpecialCondHolds rule_EIA_22_1 { insurableHours := 600, facts := [.qualifiesToReceiveBenefits] } = false := by
  decide

-- 6. EIA-22-3 (s. 22(3)): provincial pregnancy benefit offset
theorem cond_eis_22_3_both_payable :
    eiSpecialCondHolds rule_EIA_22_3 { facts := [.maternityBenefitsPayableUnderAct, .provincialPregnancyBenefitsPayable] } = true := by
  decide

theorem cond_eis_22_3_no_ei_maternity :
    eiSpecialCondHolds rule_EIA_22_3 { facts := [.provincialPregnancyBenefitsPayable] } = false := by
  decide

theorem cond_eis_22_3_no_provincial_pregnancy :
    eiSpecialCondHolds rule_EIA_22_3 { facts := [.maternityBenefitsPayableUnderAct] } = false := by
  decide

-- 7. EIA-22-5 (s. 22(5)): employer reduced-premium wage-loss plan deduction (maternity, major attachment; s. 19(3) priority carried on subjectTo override edge)
theorem cond_eis_22_5_deduction_applies :
    eiSpecialCondHolds rule_EIA_22_5 { insurableHours := 600, facts := [.qualifiesToReceiveBenefits, .maternityBenefitsPayableForWeek, .employerReducedPremiumPlanPayableForWeek] } = true := by
  decide

theorem cond_eis_22_5_minor_attachment_fails :
    eiSpecialCondHolds rule_EIA_22_5 { insurableHours := 599, facts := [.qualifiesToReceiveBenefits, .maternityBenefitsPayableForWeek, .employerReducedPremiumPlanPayableForWeek] } = false := by
  decide

theorem cond_eis_22_5_not_qualified_fails :
    eiSpecialCondHolds rule_EIA_22_5 { insurableHours := 600, facts := [.maternityBenefitsPayableForWeek, .employerReducedPremiumPlanPayableForWeek] } = false := by
  decide

theorem cond_eis_22_5_no_maternity_payable :
    eiSpecialCondHolds rule_EIA_22_5 { insurableHours := 600, facts := [.qualifiesToReceiveBenefits, .employerReducedPremiumPlanPayableForWeek] } = false := by
  decide

theorem cond_eis_22_5_no_employer_plan :
    eiSpecialCondHolds rule_EIA_22_5 { insurableHours := 600, facts := [.qualifiesToReceiveBenefits, .maternityBenefitsPayableForWeek] } = false := by
  decide

-- 8. EIA-22-6 (s. 22(6)): hospitalized newborn extension of maternity window
theorem cond_eis_22_6_hospitalized :
    eiSpecialCondHolds rule_EIA_22_6 { facts := [.childBornOfPregnancyHospitalized] } = true := by
  decide

theorem cond_eis_22_6_not_hospitalized :
    eiSpecialCondHolds rule_EIA_22_6 {} = false := by
  decide

-- 9. EIA-23-1 (s. 23(1)): parental benefits entitlement (newborn OR adoption)
theorem cond_eis_23_1_newborn :
    eiSpecialCondHolds rule_EIA_23_1 { insurableHours := 600, facts := [.qualifiesToReceiveBenefits, .caringForNewbornChild] } = true := by
  decide

theorem cond_eis_23_1_adoption :
    eiSpecialCondHolds rule_EIA_23_1 { insurableHours := 600, facts := [.qualifiesToReceiveBenefits, .caringForChildPlacedForAdoption] } = true := by
  decide

theorem cond_eis_23_1_hours_599_fails :
    eiSpecialCondHolds rule_EIA_23_1 { insurableHours := 599, facts := [.qualifiesToReceiveBenefits, .caringForNewbornChild] } = false := by
  decide

theorem cond_eis_23_1_not_qualified_fails :
    eiSpecialCondHolds rule_EIA_23_1 { insurableHours := 600, facts := [.caringForNewbornChild] } = false := by
  decide

theorem cond_eis_23_1_no_child_care_fails :
    eiSpecialCondHolds rule_EIA_23_1 { insurableHours := 600, facts := [.qualifiesToReceiveBenefits] } = false := by
  decide

-- 10. EIA-23-ELECT (s. 23(1.1)): standard vs extended parental election duty
theorem cond_eis_23_elect_claim_made :
    eiSpecialCondHolds rule_EIA_23_ELECT { facts := [.makesParentalClaimUnderS23] } = true := by
  decide

theorem cond_eis_23_elect_no_claim :
    eiSpecialCondHolds rule_EIA_23_ELECT {} = false := by
  decide

-- 11. EIA-23-IRREV (s. 23(1.2)): irrevocability of parental election (s. 23 OR s. 152.05)
theorem cond_eis_23_irrev_paid_s23 :
    eiSpecialCondHolds rule_EIA_23_IRREV { facts := [.parentalBenefitsPaidUnderS23ForSameChild] } = true := by
  decide

theorem cond_eis_23_irrev_paid_s152_05 :
    eiSpecialCondHolds rule_EIA_23_IRREV { facts := [.parentalBenefitsPaidUnderS152_05ForSameChild] } = true := by
  decide

theorem cond_eis_23_irrev_unpaid :
    eiSpecialCondHolds rule_EIA_23_IRREV {} = false := by
  decide

-- 12. EIA-23-FIRST (s. 23(1.3)): first-to-elect binding rule
theorem cond_eis_23_first_two_s23_claimants :
    eiSpecialCondHolds rule_EIA_23_FIRST { facts := [.twoMajorAttachmentClaimantsUnderS23ForSameChild] } = true := by
  decide

theorem cond_eis_23_first_s23_and_s152_05 :
    eiSpecialCondHolds rule_EIA_23_FIRST { facts := [.majorAttachmentClaimantUnderS23ForSameChild, .individualClaimUnderS152_05ForSameChild] } = true := by
  decide

theorem cond_eis_23_first_single_s23_fails :
    eiSpecialCondHolds rule_EIA_23_FIRST { facts := [.majorAttachmentClaimantUnderS23ForSameChild] } = false := by
  decide

theorem cond_eis_23_first_single_s152_05_fails :
    eiSpecialCondHolds rule_EIA_23_FIRST { facts := [.individualClaimUnderS152_05ForSameChild] } = false := by
  decide

-- 13. EIA-23-4-STD (s. 23(4) standard): division of standard parental weeks
theorem cond_eis_23_4_std_two_s23 :
    eiSpecialCondHolds rule_EIA_23_4_STD { parentalElection := .standard, facts := [.twoMajorAttachmentClaimantsUnderS23ForSameChild] } = true := by
  decide

theorem cond_eis_23_4_std_s23_and_s152_05 :
    eiSpecialCondHolds rule_EIA_23_4_STD { parentalElection := .standard, facts := [.majorAttachmentClaimantUnderS23ForSameChild, .individualClaimUnderS152_05ForSameChild] } = true := by
  decide

theorem cond_eis_23_4_std_wrong_election_extended :
    eiSpecialCondHolds rule_EIA_23_4_STD { parentalElection := .extended, facts := [.twoMajorAttachmentClaimantsUnderS23ForSameChild] } = false := by
  decide

theorem cond_eis_23_4_std_no_election :
    eiSpecialCondHolds rule_EIA_23_4_STD { parentalElection := .noElection, facts := [.twoMajorAttachmentClaimantsUnderS23ForSameChild] } = false := by
  decide

theorem cond_eis_23_4_std_single_claimant_fails :
    eiSpecialCondHolds rule_EIA_23_4_STD { parentalElection := .standard, facts := [.majorAttachmentClaimantUnderS23ForSameChild] } = false := by
  decide

theorem cond_eis_23_4_std_single_s152_05_fails :
    eiSpecialCondHolds rule_EIA_23_4_STD { parentalElection := .standard, facts := [.individualClaimUnderS152_05ForSameChild] } = false := by
  decide

-- 14. EIA-23-4-EXT (s. 23(4) extended): division of extended parental weeks
theorem cond_eis_23_4_ext_two_s23 :
    eiSpecialCondHolds rule_EIA_23_4_EXT { parentalElection := .extended, facts := [.twoMajorAttachmentClaimantsUnderS23ForSameChild] } = true := by
  decide

theorem cond_eis_23_4_ext_s23_and_s152_05 :
    eiSpecialCondHolds rule_EIA_23_4_EXT { parentalElection := .extended, facts := [.majorAttachmentClaimantUnderS23ForSameChild, .individualClaimUnderS152_05ForSameChild] } = true := by
  decide

theorem cond_eis_23_4_ext_wrong_election_standard :
    eiSpecialCondHolds rule_EIA_23_4_EXT { parentalElection := .standard, facts := [.twoMajorAttachmentClaimantsUnderS23ForSameChild] } = false := by
  decide

theorem cond_eis_23_4_ext_no_election :
    eiSpecialCondHolds rule_EIA_23_4_EXT { parentalElection := .noElection, facts := [.twoMajorAttachmentClaimantsUnderS23ForSameChild] } = false := by
  decide

theorem cond_eis_23_4_ext_single_s23_fails :
    eiSpecialCondHolds rule_EIA_23_4_EXT { parentalElection := .extended, facts := [.majorAttachmentClaimantUnderS23ForSameChild] } = false := by
  decide

theorem cond_eis_23_4_ext_single_claimant_fails :
    eiSpecialCondHolds rule_EIA_23_4_EXT { parentalElection := .extended, facts := [.individualClaimUnderS152_05ForSameChild] } = false := by
  decide

-- 15. EIA-23.1-2 (s. 23.1(2)): compassionate care benefits entitlement
theorem cond_eis_23_1_2_doctor_cert :
    eiSpecialCondHolds rule_EIA_23_1_2 { insurableHours := 600, certIssuer := .medicalDoctor, facts := [.qualifiesToReceiveBenefits, .certifiesSignificantRiskOfDeathWithin26Weeks, .certifiesFamilyCareOrSupportRequired] } = true := by
  decide

theorem cond_eis_23_1_2_np_cert :
    eiSpecialCondHolds rule_EIA_23_1_2 { insurableHours := 600, certIssuer := .nursePractitioner, facts := [.qualifiesToReceiveBenefits, .certifiesSignificantRiskOfDeathWithin26Weeks, .certifiesFamilyCareOrSupportRequired] } = true := by
  decide

theorem cond_eis_23_1_2_hours_599_fails :
    eiSpecialCondHolds rule_EIA_23_1_2 { insurableHours := 599, certIssuer := .medicalDoctor, facts := [.qualifiesToReceiveBenefits, .certifiesSignificantRiskOfDeathWithin26Weeks, .certifiesFamilyCareOrSupportRequired] } = false := by
  decide

theorem cond_eis_23_1_2_not_qualified_fails :
    eiSpecialCondHolds rule_EIA_23_1_2 { insurableHours := 600, certIssuer := .medicalDoctor, facts := [.certifiesSignificantRiskOfDeathWithin26Weeks, .certifiesFamilyCareOrSupportRequired] } = false := by
  decide

theorem cond_eis_23_1_2_no_cert_fails :
    eiSpecialCondHolds rule_EIA_23_1_2 { insurableHours := 600, certIssuer := .noCertificate, facts := [.qualifiesToReceiveBenefits, .certifiesSignificantRiskOfDeathWithin26Weeks, .certifiesFamilyCareOrSupportRequired] } = false := by
  decide

theorem cond_eis_23_1_2_prescribed_practitioner_base_fails :
    eiSpecialCondHolds rule_EIA_23_1_2 { insurableHours := 600, certIssuer := .prescribedPractitioner, facts := [.qualifiesToReceiveBenefits, .certifiesSignificantRiskOfDeathWithin26Weeks, .certifiesFamilyCareOrSupportRequired] } = false := by
  decide

theorem cond_eis_23_1_2_missing_risk_cert_fails :
    eiSpecialCondHolds rule_EIA_23_1_2 { insurableHours := 600, certIssuer := .medicalDoctor, facts := [.qualifiesToReceiveBenefits, .certifiesFamilyCareOrSupportRequired] } = false := by
  decide

theorem cond_eis_23_1_2_missing_care_cert_fails :
    eiSpecialCondHolds rule_EIA_23_1_2 { insurableHours := 600, certIssuer := .medicalDoctor, facts := [.qualifiesToReceiveBenefits, .certifiesSignificantRiskOfDeathWithin26Weeks] } = false := by
  decide

-- 16. EIA-23.1-5 (s. 23.1(5)): prescribed shorter compassionate care period
theorem cond_eis_23_1_5_prescribed :
    eiSpecialCondHolds rule_EIA_23_1_5 { facts := [.shorterCompassionateCarePeriodPrescribed] } = true := by
  decide

theorem cond_eis_23_1_5_not_prescribed :
    eiSpecialCondHolds rule_EIA_23_1_5 {} = false := by
  decide

-- 17. EIA-23.1-8 (s. 23.1(8)): division of compassionate care weeks
theorem cond_eis_23_1_8_two_s23_1 :
    eiSpecialCondHolds rule_EIA_23_1_8 { facts := [.claimsCompassionateCareUnderS23_1, .otherClaimsCompassionateCareUnderS23_1ForSameMember] } = true := by
  decide

theorem cond_eis_23_1_8_s23_1_and_s152_06 :
    eiSpecialCondHolds rule_EIA_23_1_8 { facts := [.claimsCompassionateCareUnderS23_1, .otherClaimsCompassionateCareUnderS152_06ForSameMember] } = true := by
  decide

theorem cond_eis_23_1_8_missing_first_claimant :
    eiSpecialCondHolds rule_EIA_23_1_8 { facts := [.otherClaimsCompassionateCareUnderS23_1ForSameMember] } = false := by
  decide

theorem cond_eis_23_1_8_missing_other_claimant :
    eiSpecialCondHolds rule_EIA_23_1_8 { facts := [.claimsCompassionateCareUnderS23_1] } = false := by
  decide

-- 18. EIA-23.2-1 (s. 23.2(1)): critically ill child caregiver entitlement
theorem cond_eis_23_2_1_doctor_cert :
    eiSpecialCondHolds rule_EIA_23_2_1 { insurableHours := 600, certIssuer := .medicalDoctor, facts := [.qualifiesToReceiveBenefits, .isFamilyMemberOfCriticallyIllChild, .toCareOrSupportCriticallyIllChild, .certifiesChildCriticallyIllAndNeedsCare, .certSetsOutRequiredCarePeriod] } = true := by
  decide

theorem cond_eis_23_2_1_np_cert :
    eiSpecialCondHolds rule_EIA_23_2_1 { insurableHours := 600, certIssuer := .nursePractitioner, facts := [.qualifiesToReceiveBenefits, .isFamilyMemberOfCriticallyIllChild, .toCareOrSupportCriticallyIllChild, .certifiesChildCriticallyIllAndNeedsCare, .certSetsOutRequiredCarePeriod] } = true := by
  decide

theorem cond_eis_23_2_1_hours_599_fails :
    eiSpecialCondHolds rule_EIA_23_2_1 { insurableHours := 599, certIssuer := .medicalDoctor, facts := [.qualifiesToReceiveBenefits, .isFamilyMemberOfCriticallyIllChild, .toCareOrSupportCriticallyIllChild, .certifiesChildCriticallyIllAndNeedsCare, .certSetsOutRequiredCarePeriod] } = false := by
  decide

theorem cond_eis_23_2_1_not_qualified_fails :
    eiSpecialCondHolds rule_EIA_23_2_1 { insurableHours := 600, certIssuer := .medicalDoctor, facts := [.isFamilyMemberOfCriticallyIllChild, .toCareOrSupportCriticallyIllChild, .certifiesChildCriticallyIllAndNeedsCare, .certSetsOutRequiredCarePeriod] } = false := by
  decide

theorem cond_eis_23_2_1_not_family_member_fails :
    eiSpecialCondHolds rule_EIA_23_2_1 { insurableHours := 600, certIssuer := .medicalDoctor, facts := [.qualifiesToReceiveBenefits, .toCareOrSupportCriticallyIllChild, .certifiesChildCriticallyIllAndNeedsCare, .certSetsOutRequiredCarePeriod] } = false := by
  decide

theorem cond_eis_23_2_1_not_for_care_fails :
    eiSpecialCondHolds rule_EIA_23_2_1 { insurableHours := 600, certIssuer := .medicalDoctor, facts := [.qualifiesToReceiveBenefits, .isFamilyMemberOfCriticallyIllChild, .certifiesChildCriticallyIllAndNeedsCare, .certSetsOutRequiredCarePeriod] } = false := by
  decide

theorem cond_eis_23_2_1_no_cert_fails :
    eiSpecialCondHolds rule_EIA_23_2_1 { insurableHours := 600, certIssuer := .noCertificate, facts := [.qualifiesToReceiveBenefits, .isFamilyMemberOfCriticallyIllChild, .toCareOrSupportCriticallyIllChild, .certifiesChildCriticallyIllAndNeedsCare, .certSetsOutRequiredCarePeriod] } = false := by
  decide

theorem cond_eis_23_2_1_prescribed_practitioner_base_fails :
    eiSpecialCondHolds rule_EIA_23_2_1 { insurableHours := 600, certIssuer := .prescribedPractitioner, facts := [.qualifiesToReceiveBenefits, .isFamilyMemberOfCriticallyIllChild, .toCareOrSupportCriticallyIllChild, .certifiesChildCriticallyIllAndNeedsCare, .certSetsOutRequiredCarePeriod] } = false := by
  decide

theorem cond_eis_23_2_1_missing_illness_cert_fails :
    eiSpecialCondHolds rule_EIA_23_2_1 { insurableHours := 600, certIssuer := .medicalDoctor, facts := [.qualifiesToReceiveBenefits, .isFamilyMemberOfCriticallyIllChild, .toCareOrSupportCriticallyIllChild, .certSetsOutRequiredCarePeriod] } = false := by
  decide

theorem cond_eis_23_2_1_missing_period_cert_fails :
    eiSpecialCondHolds rule_EIA_23_2_1 { insurableHours := 600, certIssuer := .medicalDoctor, facts := [.qualifiesToReceiveBenefits, .isFamilyMemberOfCriticallyIllChild, .toCareOrSupportCriticallyIllChild, .certifiesChildCriticallyIllAndNeedsCare] } = false := by
  decide

-- 19. EIA-23.2-2 (s. 23.2(2)): prescribed medical practitioner certificate (child)
theorem cond_eis_23_2_2_prescribed :
    eiSpecialCondHolds rule_EIA_23_2_2 { facts := [.prescribedCircumstancesForChildCert] } = true := by
  decide

theorem cond_eis_23_2_2_not_prescribed :
    eiSpecialCondHolds rule_EIA_23_2_2 {} = false := by
  decide

-- 20. EIA-23.2-6 (s. 23.2(6)): waiting-period deferral (critically ill child, limbs (a)/(b)/(c))
theorem cond_eis_23_2_6_limb_a :
    eiSpecialCondHolds rule_EIA_23_2_6 { facts := [.claimsCriticallyIllChildUnderS23_2, .otherChildClaimantServedOrServingWaitingPeriod] } = true := by
  decide

theorem cond_eis_23_2_6_limb_b :
    eiSpecialCondHolds rule_EIA_23_2_6 { facts := [.claimsCriticallyIllChildUnderS23_2, .concurrentChildClaimantElectsWaitingPeriod] } = true := by
  decide

theorem cond_eis_23_2_6_limb_c :
    eiSpecialCondHolds rule_EIA_23_2_6 { facts := [.claimsCriticallyIllChildUnderS23_2, .childClaimantMeetsPrescribedWaitingDeferral] } = true := by
  decide

theorem cond_eis_23_2_6_no_s23_2_claim_fails :
    eiSpecialCondHolds rule_EIA_23_2_6 { facts := [.otherChildClaimantServedOrServingWaitingPeriod] } = false := by
  decide

theorem cond_eis_23_2_6_no_deferral_ground_fails :
    eiSpecialCondHolds rule_EIA_23_2_6 { facts := [.claimsCriticallyIllChildUnderS23_2] } = false := by
  decide

-- 21. EIA-23.2-8 (s. 23.2(8)): division of critically ill child weeks
theorem cond_eis_23_2_8_two_s23_2 :
    eiSpecialCondHolds rule_EIA_23_2_8 { facts := [.claimsCriticallyIllChildUnderS23_2, .otherClaimsCriticallyIllChildUnderS23_2ForSameChild] } = true := by
  decide

theorem cond_eis_23_2_8_s23_2_and_s152_061 :
    eiSpecialCondHolds rule_EIA_23_2_8 { facts := [.claimsCriticallyIllChildUnderS23_2, .otherClaimsCriticallyIllChildUnderS152_061ForSameChild] } = true := by
  decide

theorem cond_eis_23_2_8_missing_first_claimant :
    eiSpecialCondHolds rule_EIA_23_2_8 { facts := [.otherClaimsCriticallyIllChildUnderS23_2ForSameChild] } = false := by
  decide

theorem cond_eis_23_2_8_missing_other_claimant :
    eiSpecialCondHolds rule_EIA_23_2_8 { facts := [.claimsCriticallyIllChildUnderS23_2] } = false := by
  decide

-- 22. EIA-23.3-1 (s. 23.3(1)): critically ill adult caregiver entitlement
theorem cond_eis_23_3_1_doctor_cert :
    eiSpecialCondHolds rule_EIA_23_3_1 { insurableHours := 600, certIssuer := .medicalDoctor, facts := [.qualifiesToReceiveBenefits, .isFamilyMemberOfCriticallyIllAdult, .toCareOrSupportCriticallyIllAdult, .certifiesAdultCriticallyIllAndNeedsCare, .certSetsOutRequiredCarePeriod] } = true := by
  decide

theorem cond_eis_23_3_1_np_cert :
    eiSpecialCondHolds rule_EIA_23_3_1 { insurableHours := 600, certIssuer := .nursePractitioner, facts := [.qualifiesToReceiveBenefits, .isFamilyMemberOfCriticallyIllAdult, .toCareOrSupportCriticallyIllAdult, .certifiesAdultCriticallyIllAndNeedsCare, .certSetsOutRequiredCarePeriod] } = true := by
  decide

theorem cond_eis_23_3_1_hours_599_fails :
    eiSpecialCondHolds rule_EIA_23_3_1 { insurableHours := 599, certIssuer := .medicalDoctor, facts := [.qualifiesToReceiveBenefits, .isFamilyMemberOfCriticallyIllAdult, .toCareOrSupportCriticallyIllAdult, .certifiesAdultCriticallyIllAndNeedsCare, .certSetsOutRequiredCarePeriod] } = false := by
  decide

theorem cond_eis_23_3_1_not_qualified_fails :
    eiSpecialCondHolds rule_EIA_23_3_1 { insurableHours := 600, certIssuer := .medicalDoctor, facts := [.isFamilyMemberOfCriticallyIllAdult, .toCareOrSupportCriticallyIllAdult, .certifiesAdultCriticallyIllAndNeedsCare, .certSetsOutRequiredCarePeriod] } = false := by
  decide

theorem cond_eis_23_3_1_not_family_member_fails :
    eiSpecialCondHolds rule_EIA_23_3_1 { insurableHours := 600, certIssuer := .medicalDoctor, facts := [.qualifiesToReceiveBenefits, .toCareOrSupportCriticallyIllAdult, .certifiesAdultCriticallyIllAndNeedsCare, .certSetsOutRequiredCarePeriod] } = false := by
  decide

theorem cond_eis_23_3_1_not_for_care_fails :
    eiSpecialCondHolds rule_EIA_23_3_1 { insurableHours := 600, certIssuer := .medicalDoctor, facts := [.qualifiesToReceiveBenefits, .isFamilyMemberOfCriticallyIllAdult, .certifiesAdultCriticallyIllAndNeedsCare, .certSetsOutRequiredCarePeriod] } = false := by
  decide

theorem cond_eis_23_3_1_no_cert_fails :
    eiSpecialCondHolds rule_EIA_23_3_1 { insurableHours := 600, certIssuer := .noCertificate, facts := [.qualifiesToReceiveBenefits, .isFamilyMemberOfCriticallyIllAdult, .toCareOrSupportCriticallyIllAdult, .certifiesAdultCriticallyIllAndNeedsCare, .certSetsOutRequiredCarePeriod] } = false := by
  decide

theorem cond_eis_23_3_1_prescribed_practitioner_base_fails :
    eiSpecialCondHolds rule_EIA_23_3_1 { insurableHours := 600, certIssuer := .prescribedPractitioner, facts := [.qualifiesToReceiveBenefits, .isFamilyMemberOfCriticallyIllAdult, .toCareOrSupportCriticallyIllAdult, .certifiesAdultCriticallyIllAndNeedsCare, .certSetsOutRequiredCarePeriod] } = false := by
  decide

theorem cond_eis_23_3_1_missing_illness_cert_fails :
    eiSpecialCondHolds rule_EIA_23_3_1 { insurableHours := 600, certIssuer := .medicalDoctor, facts := [.qualifiesToReceiveBenefits, .isFamilyMemberOfCriticallyIllAdult, .toCareOrSupportCriticallyIllAdult, .certSetsOutRequiredCarePeriod] } = false := by
  decide

theorem cond_eis_23_3_1_missing_period_cert_fails :
    eiSpecialCondHolds rule_EIA_23_3_1 { insurableHours := 600, certIssuer := .medicalDoctor, facts := [.qualifiesToReceiveBenefits, .isFamilyMemberOfCriticallyIllAdult, .toCareOrSupportCriticallyIllAdult, .certifiesAdultCriticallyIllAndNeedsCare] } = false := by
  decide

-- 23. EIA-23.3-2 (s. 23.3(2)): prescribed medical practitioner certificate (adult)
theorem cond_eis_23_3_2_prescribed :
    eiSpecialCondHolds rule_EIA_23_3_2 { facts := [.prescribedCircumstancesForAdultCert] } = true := by
  decide

theorem cond_eis_23_3_2_not_prescribed :
    eiSpecialCondHolds rule_EIA_23_3_2 {} = false := by
  decide

-- 24. EIA-23.3-6 (s. 23.3(6)): division of critically ill adult weeks
theorem cond_eis_23_3_6_two_s23_3 :
    eiSpecialCondHolds rule_EIA_23_3_6 { facts := [.claimsCriticallyIllAdultUnderS23_3, .otherClaimsCriticallyIllAdultUnderS23_3ForSameAdult] } = true := by
  decide

theorem cond_eis_23_3_6_s23_3_and_s152_062 :
    eiSpecialCondHolds rule_EIA_23_3_6 { facts := [.claimsCriticallyIllAdultUnderS23_3, .otherClaimsCriticallyIllAdultUnderS152_062ForSameAdult] } = true := by
  decide

theorem cond_eis_23_3_6_missing_first_claimant :
    eiSpecialCondHolds rule_EIA_23_3_6 { facts := [.otherClaimsCriticallyIllAdultUnderS23_3ForSameAdult] } = false := by
  decide

theorem cond_eis_23_3_6_missing_other_claimant :
    eiSpecialCondHolds rule_EIA_23_3_6 { facts := [.claimsCriticallyIllAdultUnderS23_3] } = false := by
  decide

-- 25. EIA-23.3-8 (s. 23.3(8)): non-overlap with compassionate care
theorem cond_eis_23_3_8_s23_3_3_window :
    eiSpecialCondHolds rule_EIA_23_3_8 { facts := [.withinCriticallyIllAdultPeriodUnderS23_3_3] } = true := by
  decide

theorem cond_eis_23_3_8_s152_062_3_window :
    eiSpecialCondHolds rule_EIA_23_3_8 { facts := [.withinCriticallyIllAdultPeriodUnderS152_062_3] } = true := by
  decide

theorem cond_eis_23_3_8_no_window :
    eiSpecialCondHolds rule_EIA_23_3_8 {} = false := by
  decide

-- 26. EIA-24-1 (s. 24(1)): work-sharing benefit regulations
theorem cond_eis_24_1_all_met :
    eiSpecialCondHolds rule_EIA_24_1 { facts := [.governorInCouncilApprovesRegulations, .qualifiesToReceiveBenefits, .employedUnderApprovedWorkSharingAgreement] } = true := by
  decide

theorem cond_eis_24_1_no_gic_approval :
    eiSpecialCondHolds rule_EIA_24_1 { facts := [.qualifiesToReceiveBenefits, .employedUnderApprovedWorkSharingAgreement] } = false := by
  decide

theorem cond_eis_24_1_not_qualified :
    eiSpecialCondHolds rule_EIA_24_1 { facts := [.governorInCouncilApprovesRegulations, .employedUnderApprovedWorkSharingAgreement] } = false := by
  decide

theorem cond_eis_24_1_no_approved_agreement :
    eiSpecialCondHolds rule_EIA_24_1 { facts := [.governorInCouncilApprovesRegulations, .qualifiesToReceiveBenefits] } = false := by
  decide

-- 27. EIA-153.1-1 (s. 153.1(1)): Part VIII.1 alternate access to special benefits (>=600h, does not qualify under s. 7)
theorem cond_eis_153_1_1_eligible_600h :
    eiSpecialCondHolds rule_EIA_153_1_1 { insurableHours := 600, facts := [.governorInCouncilApprovesRegulations, .isInsuredPerson] } = true := by
  decide

theorem cond_eis_153_1_1_no_gic_approval :
    eiSpecialCondHolds rule_EIA_153_1_1 { insurableHours := 600, facts := [.isInsuredPerson] } = false := by
  decide

theorem cond_eis_153_1_1_not_insured :
    eiSpecialCondHolds rule_EIA_153_1_1 { insurableHours := 600, facts := [.governorInCouncilApprovesRegulations] } = false := by
  decide

theorem cond_eis_153_1_1_hours_599_fails :
    eiSpecialCondHolds rule_EIA_153_1_1 { insurableHours := 599, facts := [.governorInCouncilApprovesRegulations, .isInsuredPerson] } = false := by
  decide

theorem cond_eis_153_1_1_qualifies_under_s7_fails :
    eiSpecialCondHolds rule_EIA_153_1_1 { insurableHours := 600, facts := [.governorInCouncilApprovesRegulations, .isInsuredPerson, .qualifiesUnderS7] } = false := by
  decide

end CaLaw.Rules.EiSpecialBenefits
