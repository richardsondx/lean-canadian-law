import CaLaw.Rules.SeniorsFamilies
import CaLaw.Semantics.NextOther

namespace CaLaw.Semantics.NextOtherSeniorsFamilies
open CaLaw.Semantics.NextOther CaLaw.Rules
set_option maxRecDepth 8192
set_option maxHeartbeats 1000000

namespace rule_SF_248_AMOUNT

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.SeniorsFamilies.rule_SF_248_AMOUNT x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "stock dividend valuation rules in s. 248(1) 'amount' paras. (a)-(c)" = false ∧
    x.candidate "In this Act, “amount” means money, rights, or things expressed in terms of the amount of money or the value in terms of money of the right or thing, except for specialized stock-dividend valuation rules in paras. (a)–(c) (ss. 112(2.1)/(2.2)/(2.4), 187.2, 187.3, 258(3)/(5), outside this block)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.SeniorsFamilies.rule_SF_248_AMOUNT, and_assoc]

end rule_SF_248_AMOUNT

namespace rule_SF_248_APPROPRIATE_PCT

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.SeniorsFamilies.rule_SF_248_APPROPRIATE_PCT x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In this Act, “appropriate percentage” for a taxation year means the lowest percentage referred to in subsection 117(2) for the taxation year (s. 117(2) rate brackets are outside this block)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.SeniorsFamilies.rule_SF_248_APPROPRIATE_PCT, and_assoc]

end rule_SF_248_APPROPRIATE_PCT

namespace rule_SF_248_CLP

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.SeniorsFamilies.rule_SF_248_CLP x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "cohabits at that time in a conjugal relationship with the taxpayer AND either (a) throughout the 12-month period ending at that time or (b) would be the parent of a child of whom the taxpayer is a parent read without reference to s. 252(1)(c) and (e) and s. 252(2)(a)(iii)" = true ∧
    x.premise "deemed to continue cohabiting at any particular time thereafter unless living separate and apart at the particular time for a period of at least 90 days that includes the particular time because of a breakdown of their conjugal relationship" = true ∧
    x.defeats "252(1)" = false ∧
    x.defeats "252(2)" = false ∧
    x.candidate "In this Act, “common-law partner” of a taxpayer at any time means a person who cohabits at that time in a conjugal relationship with the taxpayer and (a) has so cohabited throughout the 12-month period that ends at that time, or (b) would be the parent of a child of whom the taxpayer is a parent if this Act were read without reference to paragraphs 252(1)(c) and (e) and subparagraph 252(2)(a)(iii); once cohabiting in a conjugal relationship, they are deemed to continue cohabiting at any particular time after that time unless living separate and apart at the particular time for a period of at least 90 days that includes the particular time because of a breakdown of their conjugal relationship." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.SeniorsFamilies.rule_SF_248_CLP, and_assoc]

end rule_SF_248_CLP

namespace rule_SF_248_CLSHIP

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.SeniorsFamilies.rule_SF_248_CLSHIP x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In this Act, “common-law partnership” means the relationship between two persons who are common-law partners of each other." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.SeniorsFamilies.rule_SF_248_CLSHIP, and_assoc]

end rule_SF_248_CLSHIP

namespace rule_SF_248_DEATH_BENEFIT

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.SeniorsFamilies.rule_SF_248_DEATH_BENEFIT x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "total amounts received by a taxpayer in a taxation year on or after an employee's death in recognition of service in an office or employment" = true ∧
    x.premise "(a) sole surviving spouse/common-law partner recipient: minus lesser(yearReceived, excess($10,000, priorYearsReceivedOnOrAfterDeath))" = true ∧
    x.premise "(b) non-surviving-spouse recipient: minus lesser(yearReceived, excess($10,000, spouseReceivedEver) × (yearReceived / allOthersReceivedEver))" = true ∧
    x.candidate "In this Act, “death benefit” means the total of all amounts received by a taxpayer in a taxation year on or after the death of an employee in recognition of the employee's service in an office or employment, minus: (a) where the taxpayer is the only person who has received such an amount and who is a surviving spouse or common-law partner of the employee, the lesser of (i) the total so received by the taxpayer in the year and (ii) the excess, if any, of $10,000 over the total of all such amounts received by the taxpayer in preceding taxation years on or after the employee's death; or (b) where the taxpayer is not the surviving spouse or common-law partner, the lesser of (i) the total so received by the taxpayer in the year and (ii) the proportion (B/C) of the excess of $10,000 over total amounts ever received by the surviving spouse or common-law partner that (i) bears to total amounts ever received by all taxpayers other than the surviving spouse or common-law partner. The typed formula encodes branch (a) (`excess(deathBenefitReceived, lesser(deathBenefitReceived, excess(10000, priorDeathBenefitsReceived)))`); branch (b) requires variable-by-variable proration B/C. Bilingual parity note: FR (a)(ii) reads 'au cours des années d’imposition antérieures au décès de l’employé ou postérieurement', which could be misread as years before death; EN ('in preceding taxation years on or after the death') is clear and followed." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.SeniorsFamilies.rule_SF_248_DEATH_BENEFIT, and_assoc]

end rule_SF_248_DEATH_BENEFIT

namespace rule_SF_248_FILING_DUE_DATE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.SeniorsFamilies.rule_SF_248_FILING_DUE_DATE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In this Act, “filing-due date” for a taxation year of a taxpayer means the day on or before which the taxpayer's Part I return of income for the year is required to be filed (or would be required if tax under Part I were payable by the taxpayer for the year). Return filing deadlines live in s. 150 (outside this block)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.SeniorsFamilies.rule_SF_248_FILING_DUE_DATE, and_assoc]

end rule_SF_248_FILING_DUE_DATE

namespace rule_SF_248_INDIVIDUAL

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.SeniorsFamilies.rule_SF_248_INDIVIDUAL x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In this Act, “individual” means a person other than a corporation." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.SeniorsFamilies.rule_SF_248_INDIVIDUAL, and_assoc]

end rule_SF_248_INDIVIDUAL

namespace rule_SF_248_MINISTER

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.SeniorsFamilies.rule_SF_248_MINISTER x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In this Act, “Minister” means the Minister of National Revenue." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.SeniorsFamilies.rule_SF_248_MINISTER, and_assoc]

end rule_SF_248_MINISTER

namespace rule_SF_248_PERSON

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.SeniorsFamilies.rule_SF_248_PERSON x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In this Act, “person”, or any word or expression descriptive of a person (FR adds separate sentence: 'La notion est visée dans des formulations générales, impersonnelles ou comportant des pronoms ou adjectifs indéfinis'), includes any corporation, any entity exempt because of subsection 149(1) from tax under Part I on all or part of the entity's taxable income, and the heirs, executors, liquidators of a succession, administrators, or other legal representatives of such a person according to the law of that part of Canada to which the context extends (s. 149(1) is outside this block)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.SeniorsFamilies.rule_SF_248_PERSON, and_assoc]

end rule_SF_248_PERSON

namespace rule_SF_248_PRESCRIBED

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.SeniorsFamilies.rule_SF_248_PRESCRIBED x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In this Act, “prescribed” means (a) in the case of a form, the information to be given on a form or the manner of filing a form, authorized by the Minister, (a.1) in the case of the manner of making or filing an election, authorized by the Minister, and (b) in any other case, prescribed by regulation (FR: 'par règlement du gouverneur en conseil') or determined in accordance with rules prescribed by regulation. Income Tax Regulations and Ministerial forms are outside this block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.SeniorsFamilies.rule_SF_248_PRESCRIBED, and_assoc]

end rule_SF_248_PRESCRIBED

namespace rule_SF_248_RPP

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.SeniorsFamilies.rule_SF_248_RPP x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In this Act, “registered pension plan” means a pension plan (other than a pooled pension plan) registered by the Minister for the purposes of the Act whose registration has not been revoked (registration rules in s. 147.1 are outside this block)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.SeniorsFamilies.rule_SF_248_RPP, and_assoc]

end rule_SF_248_RPP

namespace rule_SF_248_RCA

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.SeniorsFamilies.rule_SF_248_RCA x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "excludes: (a) RPP, (a.1) PRPP, (b) disability or income maintenance insurance plan with an insurance corporation, (c) DPSP, (d) employees profit sharing plan, (e) RRSP, (f) employee trust, (f.1) employee life and health trust, (g) group sickness or accident insurance plan, (h) supplementary unemployment benefit plan, (i) s. 149(1)(y) vacation pay trust, (j) a plan or arrangement established to defer the salary or wages of a professional athlete for services with a team participating in a league having regularly scheduled games ('athlete's plan'), where (i) it would be a salary deferral arrangement but for para. (j) of the s. 248(1) definition 'salary deferral arrangement' and (ii) for a Canadian team, the custodian carries on business through a fixed place of business in Canada and is licensed or otherwise authorized under federal or provincial law to carry on in Canada the business of offering to the public its services as trustee, (k) a salary deferral arrangement, whether or not deferred amounts thereunder are required to be included as benefits under s. 6(1)(a) in computing a taxpayer's income, (l) non-athlete plan maintained primarily for non-residents for services outside Canada, (m) insurance policy, (n) prescribed plan or arrangement (external definitions outside this block)" = true ∧
    x.premise "closing deeming: if a particular person holds property in trust under an arrangement that would be an RCA if held by another person, the arrangement is deemed an RCA with that particular person as custodian" = true ∧
    x.defeats "paragraph (j) of the definition salary deferral arrangement in subsection 248(1)" = false ∧
    x.candidate "In this Act, “retirement compensation arrangement” means a plan or arrangement under which contributions (other than payments made to acquire an interest in a life insurance policy) are made by an employer or former employer of a taxpayer, or by a person with whom the employer or former employer does not deal at arm's length, to another person or partnership (the 'custodian') in connection with benefits that are to be or may be received or enjoyed by any person on, after, or in contemplation of any substantial change in services rendered by the taxpayer, retirement, or loss of office or employment, excluding paras. (a)–(n); and where a particular person holds property in trust under an arrangement that would be an RCA if held by another person, it is deemed to be an RCA of which the particular person is the custodian." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.SeniorsFamilies.rule_SF_248_RCA, and_assoc]

end rule_SF_248_RCA

namespace rule_SF_248_SCDE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.SeniorsFamilies.rule_SF_248_SCDE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In this Act, “self-contained domestic establishment” means a dwelling-house, apartment, or other similar place of residence in which place a person as a general rule sleeps and eats." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.SeniorsFamilies.rule_SF_248_SCDE, and_assoc]

end rule_SF_248_SCDE

namespace rule_SF_248_TAXPAYER

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.SeniorsFamilies.rule_SF_248_TAXPAYER x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In this Act, “taxpayer” includes any person whether or not liable to pay tax." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.SeniorsFamilies.rule_SF_248_TAXPAYER, and_assoc]

end rule_SF_248_TAXPAYER

namespace rule_SF_252_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.SeniorsFamilies.rule_SF_252_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "includes (a) legal child, (b) wholly dependent person under custody and control (or immediately before age 19), (c) child of spouse/common-law partner, (e) spouse/common-law partner of a child (FR: 'le conjoint d’un enfant')" = true ∧
    x.candidate "In this Act, words referring to a “child” of a taxpayer include (a) a person of whom the taxpayer is the legal parent, (b) a person wholly dependent on the taxpayer for support (FR omits 'for support': 'entièrement à la charge du contribuable') of whom the taxpayer has (or immediately before the person attained age 19 had), in law or in fact, custody and control, (c) a child of the taxpayer's spouse or common-law partner, and (e) a spouse or common-law partner of a child of the taxpayer (bilingual divergence: FR (e) reads only 'le conjoint d’un enfant', unlike 'époux ou conjoint de fait' in (c); para. (d) repealed)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.SeniorsFamilies.rule_SF_252_1, and_assoc]

end rule_SF_252_1

namespace rule_SF_252_2A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.SeniorsFamilies.rule_SF_252_2A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In this Act, words referring to a “parent” of a taxpayer include a person (i) whose child the taxpayer is, (ii) whose child the taxpayer had previously been within s. 252(1)(b), or (iii) who is a parent of the taxpayer's spouse or common-law partner." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.SeniorsFamilies.rule_SF_252_2A, and_assoc]

end rule_SF_252_2A

namespace rule_SF_252_2B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.SeniorsFamilies.rule_SF_252_2B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In this Act, words referring to a “brother” of a taxpayer include (i) the brother of the taxpayer's spouse or common-law partner, or (ii) the spouse or common-law partner of the taxpayer's sister." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.SeniorsFamilies.rule_SF_252_2B, and_assoc]

end rule_SF_252_2B

namespace rule_SF_252_2C

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.SeniorsFamilies.rule_SF_252_2C x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In this Act, words referring to a “sister” of a taxpayer include (i) the sister of the taxpayer's spouse or common-law partner, or (ii) the spouse or common-law partner of the taxpayer's brother." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.SeniorsFamilies.rule_SF_252_2C, and_assoc]

end rule_SF_252_2C

namespace rule_SF_252_2D

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.SeniorsFamilies.rule_SF_252_2D x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In this Act, words referring to a “grandparent” of a taxpayer include (i) the grandfather or grandmother of the taxpayer's spouse or common-law partner, or (ii) the spouse or common-law partner of the taxpayer's grandfather or grandmother." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.SeniorsFamilies.rule_SF_252_2D, and_assoc]

end rule_SF_252_2D

namespace rule_SF_252_2E

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.SeniorsFamilies.rule_SF_252_2E x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In this Act, words referring to an “aunt” or “uncle” of a taxpayer include the spouse or common-law partner of the taxpayer's aunt or uncle, as the case may be." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.SeniorsFamilies.rule_SF_252_2E, and_assoc]

end rule_SF_252_2E

namespace rule_SF_252_2F

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.SeniorsFamilies.rule_SF_252_2F x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In this Act, words referring to a “great-aunt” or “great-uncle” of a taxpayer include the spouse or common-law partner of the taxpayer's great-aunt or great-uncle, as the case may be." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.SeniorsFamilies.rule_SF_252_2F, and_assoc]

end rule_SF_252_2F

namespace rule_SF_252_2G

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.SeniorsFamilies.rule_SF_252_2G x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In this Act, words referring to a “niece” or “nephew” of a taxpayer include the niece or nephew, as the case may be, of the taxpayer's spouse or common-law partner." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.SeniorsFamilies.rule_SF_252_2G, and_assoc]

end rule_SF_252_2G

namespace rule_SF_257

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.SeniorsFamilies.rule_SF_257 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "provisions that specifically provide otherwise" = false ∧
    x.candidate "Negative algebraic formula results deemed nil: except as specifically otherwise provided (FR: 'Sauf disposition contraire', omitting 'specifically'), where an amount or number required under the Act to be determined or calculated by or in accordance with an algebraic formula would otherwise be negative, it is deemed to be nil (0; FR: 'doit être considéré comme égal à zéro'). Typed formula computes the floor `greater(0, algebraicResult)`." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.SeniorsFamilies.rule_SF_257, and_assoc]

end rule_SF_257

namespace rule_SF_60_03_1_EPI

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.SeniorsFamilies.rule_SF_60_03_1_EPI x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a) s. 118(7) eligible pension income of the individual for the year (`s118Epi`)" = true ∧
    x.premise "(b) `rcaLifeAnnuityIfAttained65` = 0 unless the individual attained age 65 before the end of the year; when age 65+, payments made in the year to the individual (A) out of or under an RCA providing benefits that supplement an RPP (other than a Part LXXXIII individual pension plan) AND (B) in respect of a life annuity attributable to periods of employment for which benefits are also provided to the individual under that RPP, capped at excess(35 × defined benefit limit, (a))" = true ∧
    x.premise "(c) no age gate: amounts received by the individual in the year on account of a Veterans Well-being Act Part 2 RISB payable to the individual or IRB payable to the individual determined under s. 19.1(1), s. 23(1)(b), or s. 26.1(1) of that Act (as modified under Part 5), capped at excess(35 × defined benefit limit, (a) + (b))" = true ∧
    x.candidate "In s. 60.03, “eligible pension income” of an individual for a taxation year means the total of (a) the individual's s. 118(7) eligible pension income (`s118Epi`), (b) if the individual has attained age 65 before the end of the year, the lesser of (i) total payments made in the year to the individual out of or under an RCA that provides benefits that supplement benefits provided under an RPP (where that RPP is not an individual pension plan for Part LXXXIII of the Income Tax Regulations) in respect of a life annuity attributable to employment periods also covered under that RPP (`rcaLifeAnnuityIfAttained65`, which is 0 if under 65) and (ii) the excess, if any, of 35 × the Income Tax Regulations s. 8500(1) defined benefit limit (`dbLimit`) over para. (a), and (c) the lesser of (i) total amounts received in the year on account of a Veterans Well-being Act Part 2 retirement income security benefit or income replacement benefit determined under s. 19.1(1), s. 23(1)(b), or s. 26.1(1) of that Act (as modified, where applicable, under Part 5 of that Act) (`vetBenefits`) and (ii) the excess, if any, of 35 × `dbLimit` over (a) + (b). Veterans Well-being Act and Income Tax Regulations s. 8500(1) / Part LXXXIII are outside this block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.SeniorsFamilies.rule_SF_60_03_1_EPI, and_assoc]

end rule_SF_60_03_1_EPI

namespace rule_SF_60_03_1_JE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.SeniorsFamilies.rule_SF_60_03_1_JE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "made jointly in prescribed form by the pensioner and pension transferee" = true ∧
    x.premise "filed with the Minister with both returns of income for the taxation year on or before their respective filing-due dates" = true ∧
    x.candidate "In s. 60.03, “joint election” in respect of a pensioner and a pension transferee for a taxation year means an election made jointly in prescribed form by the pensioner and pension transferee and filed with the Minister with both their returns of income for the taxation year on or before their respective filing-due dates for that year." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.SeniorsFamilies.rule_SF_60_03_1_JE, and_assoc]

end rule_SF_60_03_1_JE

namespace rule_SF_60_03_1_PENSIONER

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.SeniorsFamilies.rule_SF_60_03_1_PENSIONER x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a) receives eligible pension income in the taxation year" = true ∧
    x.premise "(b) resident in Canada immediately before death (if deceased in the year) or at the end of the calendar year in which the taxation year ends" = true ∧
    x.candidate "In s. 60.03, “pensioner” for a taxation year means an individual who (a) receives eligible pension income in the taxation year, and (b) is resident in Canada (i) if the individual dies in the taxation year, immediately before death, or (ii) in any other case, at the end of the calendar year in which the taxation year ends." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.SeniorsFamilies.rule_SF_60_03_1_PENSIONER, and_assoc]

end rule_SF_60_03_1_PENSIONER

namespace rule_SF_60_03_1_PI

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.SeniorsFamilies.rule_SF_60_03_1_PI x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In s. 60.03, “pension income” has the meaning assigned by section 118." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.SeniorsFamilies.rule_SF_60_03_1_PI, and_assoc]

end rule_SF_60_03_1_PI

namespace rule_SF_60_03_1_PT

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.SeniorsFamilies.rule_SF_60_03_1_PT x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a) resident in Canada immediately before death (if deceased in the year) or at the end of the calendar year in which the taxation year ends" = true ∧
    x.premise "(b) married to or in a common-law partnership with a pensioner at any time in the year" = true ∧
    x.premise "(b) carve-out: NOT living separate and apart at year-end and for a period of >= 90 days commencing in the taxation year due to breakdown of marriage or common-law partnership" = true ∧
    x.candidate "In s. 60.03, “pension transferee” for a taxation year means an individual who (a) is resident in Canada immediately before death (if deceased in the year) or at the end of the calendar year in which the taxation year ends, and (b) at any time in the taxation year is married to, or in a common-law partnership with, a pensioner (FR: 'est l’époux ou le conjoint de fait d’un pensionné') and is not, by reason of breakdown of their marriage or common-law partnership, living separate and apart from the pensioner at the end of the taxation year and for a period of at least 90 days commencing in the taxation year." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.SeniorsFamilies.rule_SF_60_03_1_PT, and_assoc]

end rule_SF_60_03_1_PT

namespace rule_SF_60_03_1_QPI

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.SeniorsFamilies.rule_SF_60_03_1_QPI x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In s. 60.03, “qualified pension income” has the meaning assigned by section 118." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.SeniorsFamilies.rule_SF_60_03_1_QPI, and_assoc]

end rule_SF_60_03_1_QPI

namespace rule_SF_60_03_1_SPA

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.SeniorsFamilies.rule_SF_60_03_1_SPA x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "amount elected (`electedAmount`) by pensioner and pension transferee in a joint election for the taxation year, capped at 0.5 × s6003Epi × (B / C)" = true ∧
    x.premise "monthFraction = B / C with 0 <= B <= C, where B counts every month in the pensioner's taxation year at any time during which the pensioner was married to or in a common-law partnership with the pension transferee and C is the number of months in that taxation year" = true ∧
    x.candidate "In s. 60.03, “split-pension amount” for a taxation year is the amount elected (`electedAmount`) by a pensioner and pension transferee in a joint election for the year, not exceeding `0.5 × A × (B / C)`, where `A` is the pensioner's s. 60.03(1) eligible pension income (`s6003Epi`), `B` is the number of months in the pensioner's taxation year at any time during which the pensioner was married to or in a common-law partnership with the pension transferee, and `C` is the number of months in the pensioner's taxation year. The typed formula computes `lesser(electedAmount, 0.5 × s6003Epi × monthFraction)` where `monthFraction = B / C` with `0 <= B <= C` (variable-by-variable division has no Expr operator)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.SeniorsFamilies.rule_SF_60_03_1_SPA, and_assoc]

end rule_SF_60_03_1_SPA

namespace rule_SF_60_03_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.SeniorsFamilies.rule_SF_60_03_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "pensioner and pension transferee have made a joint election for the taxation year (EN: 'in'; FR: 'pour')" = true ∧
    x.premise "applies for the purpose of s. 118(3) pension income credit" = true ∧
    x.premise "(b)(iii) Veterans benefits character transfers to pension transferee ONLY if the pension transferee has attained age 65 before the end of the taxation year" = true ∧
    x.candidate "Effect of pension income split for s. 118(3): where a pensioner and pension transferee have made a joint election for a taxation year (bilingual parity: EN reads 'made a joint election in a taxation year' while FR reads 'pour une année d’imposition'; FR reflects actual filing timing), (a) the pensioner is deemed not to have received the split-pension amount portion of their pension income, qualified pension income, or s. 60.03(1)(c)(i) Veterans benefits, and (b) the pension transferee is deemed to have received the split-pension amount (i) as pension income to the extent it was pension income to the pensioner, (ii) as qualified pension income to the extent it was qualified pension income to the pensioner, and (iii) as s. 60.03(1)(c)(i) Veterans benefits to that extent if the pension transferee has attained age 65 before the end of the taxation year." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.SeniorsFamilies.rule_SF_60_03_2, and_assoc]

end rule_SF_60_03_2

namespace rule_SF_60_03_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.SeniorsFamilies.rule_SF_60_03_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a pensioner" = true ∧
    x.performed "One joint election per year: a pensioner may file only one joint election under s. 60.03 for a particular taxation year." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.SeniorsFamilies.rule_SF_60_03_3, and_assoc]

end rule_SF_60_03_3

namespace rule_SF_60_03_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.SeniorsFamilies.rule_SF_60_03_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Minister establishes that either the pensioner or pension transferee made a false declaration in the joint election" = true ∧
    x.premise "false declaration was made knowingly or under circumstances amounting to gross negligence" = true ∧
    x.defeats "60.03(1)" = false ∧
    x.defeats "60.03(2)" = false ∧
    x.defeats "56(1)(a.2)" = false ∧
    x.defeats "60(c)" = false ∧
    x.candidate "False declaration invalidity: a s. 60.03 joint election is invalid if the Minister establishes that a pensioner or a pension transferee has knowingly or under circumstances amounting to gross negligence made a false declaration in the joint election." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.SeniorsFamilies.rule_SF_60_03_4, and_assoc]

end rule_SF_60_03_4

namespace rule_SF_56_1_A2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.SeniorsFamilies.rule_SF_56_1_A2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer who is a pension transferee" = true ∧
    x.premise "taxpayer is a pension transferee as defined in s. 60.03(1)" = true ∧
    x.premise "split-pension amount exists in respect of the pension transferee for the taxation year" = true ∧
    x.performed "Pension income reallocation inclusion: without restricting the generality of section 3, in computing income for a taxation year, a taxpayer who is a pension transferee (as defined in s. 60.03(1)) must include any amount that is a split-pension amount (as defined in s. 60.03(1)) in respect of the pension transferee for the taxation year (`splitPensionAmount`)." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.SeniorsFamilies.rule_SF_56_1_A2, and_assoc]

end rule_SF_56_1_A2

namespace rule_SF_60_C

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.SeniorsFamilies.rule_SF_60_C x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer who is a pensioner" = true ∧
    x.premise "taxpayer is a pensioner as defined in s. 60.03(1)" = true ∧
    x.premise "split-pension amount exists in respect of the pensioner for the taxation year" = true ∧
    x.invoked "Pension income reallocation deduction: there may be deducted in computing a taxpayer's income for a taxation year, such of the listed amounts as are applicable, where the taxpayer is a pensioner (as defined in s. 60.03(1)), any amount that is a split-pension amount (as defined in s. 60.03(1)) in respect of the pensioner for the taxation year (`splitPensionAmount`)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.SeniorsFamilies.rule_SF_60_C, and_assoc]

end rule_SF_60_C

namespace rule_SF_118_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.SeniorsFamilies.rule_SF_118_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual" = true ∧
    x.premise "individual computing Part I tax payable for a taxation year" = true ∧
    x.premise "credit base B capped at $2,000" = true ∧
    x.premise "(b)(ii) Veterans Well-being Act Part 2 retirement income security benefit (FR: 'qui lui est à verser'); (b)(iii) Veterans Well-being Act Part 2 income replacement benefit determined under s. 19.1(1), s. 23(1)(b), or s. 26.1(1) (as modified under Part 5)" = true ∧
    x.invoked "Pension credit: in computing Part I tax payable for a taxation year, an individual may deduct `A × B`, where `A` is the appropriate percentage for the year and `B` is the lesser of `$2,000` and the total of (i) the individual's s. 118(7) eligible pension income for the year (`s118Epi`), (ii) Veterans Well-being Act Part 2 retirement income security benefits received in the year (FR adds 'qui lui est à verser' — payable to the individual, matching s. 60.03(1)(c)(i)(A)) (`vetRisb`), and (iii) Veterans Well-being Act Part 2 income replacement benefits received in the year whose amount is determined under s. 19.1(1), s. 23(1)(b), or s. 26.1(1) of that Act (as modified, where applicable, under Part 5 of that Act) (`vetIrb`). Veterans Well-being Act is outside this block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.SeniorsFamilies.rule_SF_118_3, and_assoc]

end rule_SF_118_3

namespace rule_SF_118_7_EPI

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.SeniorsFamilies.rule_SF_118_7_EPI x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "subject to s. 118(8) exclusions and s. 118(8.1) bridging benefits deeming" = true ∧
    x.premise "(a) attained age 65 before year-end -> pension income" = true ∧
    x.premise "(b) under age 65 at year-end -> qualified pension income" = true ∧
    x.defeats "118(8)" = false ∧
    x.defeats "118(8.1)" = false ∧
    x.candidate "For the purposes of s. 118(7) and s. 118(3), subject to ss. 118(8) and (8.1), “eligible pension income” of an individual for a taxation year means (a) if the individual has attained age 65 before the end of the taxation year, the pension income received by the individual in the year, and (b) if the individual has not attained age 65 before the end of the year, the qualified pension income received by the individual in the year." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.SeniorsFamilies.rule_SF_118_7_EPI, and_assoc]

end rule_SF_118_7_EPI

namespace rule_SF_118_7_PI

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.SeniorsFamilies.rule_SF_118_7_PI x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "subject to s. 118(8) exclusions and s. 118(8.1) bridging benefits deeming" = true ∧
    x.premise "(a) included in income for the year under any of (i) life annuity from superannuation/pension plan (excl. PRPP) or SPP, (ii) RRSP annuity, (iii) RRIF payment, (iii.1) non-(i) payment (FR: periodic payment) under RPP money purchase provision or SPP, (iii.2) s. 147.5 PRPP, (iii.3) s. 146.5(2) ALDA, (iv) DPSP annuity, (v) s. 147(2)(k)(v), (vi) s. 56(1)(d) annuity excess over s. 60(a)" = true ∧
    x.premise "(b) included in income under s. 12.2 or 1952 Act s. 56(1)(d.1) accrued annuity income" = true ∧
    x.defeats "118(8)" = false ∧
    x.defeats "118(8.1)" = false ∧
    x.candidate "For the purposes of s. 118(7) and s. 118(3), subject to ss. 118(8) and (8.1), “pension income” received by an individual in a taxation year means the total of (a) income-included amounts from (i) a life annuity out of a superannuation or pension plan (other than a PRPP) or specified pension plan, (ii) RRSP / amended-plan / s. 56(1)(d.2) annuity payments, (iii) RRIF / amended-fund payments, (iii.1) a payment (FR divergence: 'à titre de paiement périodique', periodic payment), other than a payment described in (a)(i), under a money purchase provision (s. 147.1(1)) of a registered pension plan or under a specified pension plan, (iii.2) s. 147.5 PRPP inclusions, (iii.3) an amount included under s. 146.5(2) (advanced life deferred annuity), (iv) DPSP / revoked-plan annuity payments, (v) s. 147(2)(k)(v) payments, and (vi) excess of s. 56(1)(d) annuity payments over s. 60(a) capital element, plus (b) s. 12.2 or 1952 Act s. 56(1)(d.1) accrued annuity income. Underlying plan sections and PRPP/SPP definitions are outside this block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.SeniorsFamilies.rule_SF_118_7_PI, and_assoc]

end rule_SF_118_7_PI

namespace rule_SF_118_7_QPI

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.SeniorsFamilies.rule_SF_118_7_QPI x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a) life annuity out of superannuation/pension plan (excluding PRPP) or specified pension plan, OR" = true ∧
    x.premise "(b) other pension income items (a)(ii)–(vi) or (b) received as a consequence of the death of a spouse or common-law partner" = true ∧
    x.defeats "118(8)" = false ∧
    x.defeats "118(8.1)" = false ∧
    x.candidate "For the purposes of s. 118(7) and s. 118(3), subject to ss. 118(8) and (8.1), “qualified pension income” received by an individual in a taxation year means the total of income-included amounts described in (a) para. (a)(i) of 'pension income' (life annuity out of a superannuation/pension plan or specified pension plan), or (b) any of paras. (a)(ii)–(vi) or para. (b) of 'pension income' received by the individual as a consequence of the death of a spouse or common-law partner." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.SeniorsFamilies.rule_SF_118_7_QPI, and_assoc]

end rule_SF_118_7_QPI

namespace rule_SF_118_8_EXCL

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.SeniorsFamilies.rule_SF_118_8_EXCL x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "excludes (a) OAS or similar provincial payment, (b) CPP or provincial pension plan (s. 3 CPP) benefit, (c) death benefit, (d) `excess(X, excess(X, D))` = `lesser(X, D)` where D is total deductions (other than s. 60(c)) in respect of the amount X, (e) SDA/RCA/EBP/employee trust payments" = true ∧
    x.premise "excludes (f) non-Judges Act / non-Lieutenant Governors Superannuation Act payments where BOTH (i) in respect of services rendered to an employer by the individual or spouse/CLP/former spouse/CLP as an employee AND (ii) out of an unfunded supplemental plan that would have been an RCA or EBP if funded through a trust" = true ∧
    x.defeats "118(7)" = false ∧
    x.candidate "Exclusions from pension income and qualified pension income: for s. 118(7), neither 'pension income' nor 'qualified pension income' includes (a) OAS pension/supplement or similar provincial payment, (b) a benefit under the Canada Pension Plan or a provincial pension plan as defined in section 3 of that Act, (c) a death benefit, (d) the amount by which an included amount X exceeds the excess of X over total deductions (other than under s. 60(c)) in respect of that amount D (i.e., `lesser(X, D)`), (e) a payment out of or under an SDA, RCA, EBP, or employee trust, or (f) a payment (other than under the Judges Act or Lieutenant Governors Superannuation Act) where BOTH (i) the payment was in respect of services rendered to an employer by the individual, or the individual's spouse, common-law partner, or former spouse/common-law partner, as an employee, AND (ii) it was made under an unfunded supplemental plan/arrangement that would have been an RCA or EBP if funded through a trust. External Acts and SDA/EBP/employee trust definitions are outside this block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.SeniorsFamilies.rule_SF_118_8_EXCL, and_assoc]

end rule_SF_118_8_EXCL

namespace rule_SF_118_8_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.SeniorsFamilies.rule_SF_118_8_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "periodic RPP benefits payable not less frequently than annually" = true ∧
    x.premise "(a) individual or spouse/CLP/former spouse/CLP was a s. 147.1(1) member of the RPP" = true ∧
    x.premise "(b) payable period ends <= end of the month following the month member attains (or would have attained) age 65" = true ∧
    x.premise "(c) annualized bridging benefit <= maximum calendar-year OAS Part I benefit + maximum CPP/provincial pension plan benefit (other than disability, death, or survivor benefits)" = true ∧
    x.candidate "Bridging benefits: for s. 118(7), a payment in respect of a life annuity under a superannuation or pension plan is deemed to include periodic (at least annual) RPP bridging benefits where (a) the individual or their spouse/common-law partner/former spouse/common-law partner was a member under s. 147.1(1), (b) payable for a period ending no later than the end of the month following the month the member attains (or would have attained) age 65, and (c) the annualized amount does not exceed the sum of maximum OAS Part I benefits plus maximum CPP or provincial pension plan benefits (other than disability, death, or survivor benefits) for that calendar year. External OAS/CPP Acts and s. 147.1(1) are outside this block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.SeniorsFamilies.rule_SF_118_8_1, and_assoc]

end rule_SF_118_8_1

namespace rule_SF_118_1_A_CARE

abbrev CaseFacts := Findings (Taxpayer)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.SeniorsFamilies.rule_SF_118_1_A_CARE.cond.any (evalCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.SeniorsFamilies.rule_SF_118_1_A_CARE x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual supporting a spouse or common-law partner" = true ∧
    x.premise "married or in a common-law partnership at any time in the year, supports the spouse/CLP, and is not living separate and apart due to breakdown" = true ∧
    x.premise "infirmSupplementC = $2,150 if the spouse or common-law partner is dependent on the individual by reason of mental or physical infirmity; else 0" = true ∧
    x.premise "if living separate and apart at year-end due to breakdown, C.1 is spouse/CLP income while married/in CLP and not so separated" = true ∧
    x.premise "subject to s. 118(4)(a), (a.2) and s. 118(5)" = true ∧
    x.invoked "Spousal credit element C + C.01 − C.1 with infirm caregiver supplement (s. 118(1)(a) element C(A); FR: élément C(i)): where an individual is married or in a common-law partnership, supports the spouse/CLP, and does not live separate and apart due to breakdown, the pre-rate spousal credit component (ii) is `C + C.01 − C.1` (floored at 0 by s. 257), where `C` (`infirmSupplementC`) is `$2,150` (indexed under s. 117.1, outside this block) if the spouse or common-law partner is dependent on the individual by reason of mental or physical infirmity, and nil (`0`) in any other case; `C.01` is the s. 118(1.1) basic personal amount (`bpa`); and `C.1` is the spouse/CLP's income for the year (`spouseIncome`, read without s. 20(1)(ww) per s. 118(4)(a.2)). The typed formula computes the pre-rate component `excess(infirmSupplementC + bpa, spouseIncome)` (base BPA element (i) and outer `A × B` multiplication live in ita-non-refundable-credits so BPA is never double-counted and s. 118(1)(e) binds cleanly to pre-rate B amounts)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.SeniorsFamilies.rule_SF_118_1_A_CARE, and_assoc]

end rule_SF_118_1_A_CARE

namespace rule_SF_118_1_B_CARE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.SeniorsFamilies.rule_SF_118_1_B_CARE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual described in s. 118(1)(b)(i)" = true ∧
    x.premise "individual does not claim s. 118(1)(a) and satisfies s. 118(1)(b)(i) (unmarried/not in CLP, or married/in CLP and neither supported nor lived with nor supported by spouse/CLP)" = true ∧
    x.premise "satisfies s. 118(1)(b)(ii): at that time maintains (alone or jointly with one or more other persons) a self-contained domestic establishment in which the individual lives and actually supports in that establishment a person who at that time is (A) resident in Canada (except in the case of a child of the individual), (B) wholly dependent for support on the individual, or the individual and the other person or persons, (C) related to the individual, and (D) under 18 years of age or so dependent by reason of mental or physical infirmity (except in the case of a parent or grandparent of the individual)" = true ∧
    x.premise "infirmSupplementD = $2,150 if (I) dependent person >= 18 at year-end and dependent on the individual at any time in the year by reason of mental/physical infirmity, OR (II) dependent person < 18 at year-end (not a child covered by (b.1)) who by reason of mental/physical infirmity is likely for a long and continuous period of indefinite duration to depend on others for significantly more assistance (FR: 'dans une mesure plus importante') than age peers AND is so dependent on the individual at any time in the year; else 0" = true ∧
    x.premise "subject to s. 118(4)(a), (a.1), (a.2), (b) and s. 118(5)–(5.1)" = true ∧
    x.invoked "Wholly dependent person credit element D + D.01 − D.1 with infirm caregiver supplement (s. 118(1)(b) element D(A)(I)–(II); FR: élément D(i)(A)–(B)): where an individual not claiming s. 118(1)(a) meets s. 118(1)(b)(i) (not married/in CLP, or if married/in CLP neither supported nor lived with and not supported by spouse/CLP) and (ii) (at that time maintains, whether alone or jointly with one or more other persons, a self-contained domestic establishment in which the individual lives and actually supports in that establishment a person who is (A) resident in Canada except in the case of a child of the individual, (B) wholly dependent for support on the individual, or on the individual and the other person or persons, (C) related to the individual, and (D) except in the case of a parent or grandparent of the individual, either under 18 years of age or so dependent by reason of mental or physical infirmity), the pre-rate component (iv) is `D + D.01 − D.1` (floored at 0 by s. 257), where `D` (`infirmSupplementD`) is `$2,150` (indexed under s. 117.1) if (I) the dependent person is 18+ at year-end and is at any time in the year dependent on the individual by reason of mental or physical infirmity, OR (II) the dependent person is under 18 at year-end, not a child of the individual to whom para. (b.1) applies, who by reason of mental or physical infirmity is likely to be for a long and continuous period of indefinite duration dependent on others for significantly more assistance (FR divergence: 'dans une mesure plus importante', omitting 'significantly') in attending to personal needs and care than age peers AND is so dependent on the individual at any time in the year, and nil (`0`) otherwise. The typed formula computes the pre-rate component `excess(infirmSupplementD + bpa, dependantIncome)` (income read without s. 20(1)(ww) per s. 118(4)(a.2); base BPA element (iii) and outer `A × B` multiplication live in ita-non-refundable-credits)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.SeniorsFamilies.rule_SF_118_1_B_CARE, and_assoc]

end rule_SF_118_1_B_CARE

namespace rule_SF_118_1_B1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.SeniorsFamilies.rule_SF_118_1_B1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a parent of an infirm child under 18" = true ∧
    x.premise "for each qualifying child (`qualifyingChildCount`) of the individual under age 18 at the end of the taxation year" = true ∧
    x.premise "by reason of mental or physical infirmity, likely for a long and continuous period of indefinite duration to depend on others for significantly more personal-care assistance (FR: 'dans une mesure plus importante') than age peers" = true ∧
    x.premise "(i) child ordinarily resides throughout the year (s. 118(9.1) applies for birth/adoption/death) with the individual together with another parent, OR (ii) except if (i) applies, individual may (or hypothetically could, ignoring s. 118(4)(a), the 'same domestic establishment' limb of s. 118(4)(b), and the child's income) deduct under s. 118(1)(b) for the child" = true ∧
    x.premise "subject to s. 118(4)(b.1) single-claimant rule and s. 118(5)–(5.1)" = true ∧
    x.defeats "118(4)(a)" = false ∧
    x.defeats "118(4)(b)" = false ∧
    x.invoked "Caregiver amount for infirm child under 18 (s. 118(1)(b.1)): in computing Part I tax payable, an individual may deduct `A × ($2,150 × qualifyingChildCount)` (indexed under s. 117.1, outside this block) for each child of the individual under age 18 at year-end who, by reason of mental or physical infirmity, is likely for a long and continuous period of indefinite duration to be dependent on others for significantly more assistance (FR divergence: 'dans une mesure plus importante', omitting 'significantly') in attending to personal needs and care compared to children of the same age, if (i) the child ordinarily resides throughout the year with the individual and another parent (as modified by s. 118(9.1) on birth/adoption/death), or (ii) otherwise, the individual may deduct — or could deduct if s. 118(4)(a), the 'or the same domestic establishment' limit in s. 118(4)(b), did not apply and the child had no income — under s. 118(1)(b) for the child." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.SeniorsFamilies.rule_SF_118_1_B1, and_assoc]

end rule_SF_118_1_B1

namespace rule_SF_118_1_D

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.SeniorsFamilies.rule_SF_118_1_D x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual supporting an infirm spouse, common-law partner, or adult dependant" = true ∧
    x.premise "per qualifying person (summed over all qualifying persons for the year)" = true ∧
    x.premise "person is dependent on the individual at any time in the year because of mental or physical infirmity" = true ∧
    x.premise "person is (A) spouse or common-law partner of the individual, OR (B) has attained age 18 and is a s. 118(6) dependant of the individual" = true ∧
    x.premise "subject to s. 118(4)(a.2), (c), (d) and s. 118(5)" = true ∧
    x.invoked "Canada caregiver credit (s. 118(1)(d)): per qualifying person (summed across all qualifying persons for the year, since E varies per person), in computing Part I tax payable an individual may deduct `A × ($6,883 − E)` (floored at 0 by s. 257; indexed under s. 117.1, outside this block) for each person who at any time in the year (i) is dependent on the individual because of mental or physical infirmity, and (ii) is either (A) the individual's spouse or common-law partner or (B) a s. 118(6) dependant who has attained age 18, where `E` is the amount, if any, by which the person's income for the year (`personIncome`, read without s. 20(1)(ww) per s. 118(4)(a.2); EN says 'dependant’s income', resolved to 'revenu de la personne' in FR) exceeds `$16,163`." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.SeniorsFamilies.rule_SF_118_1_D, and_assoc]

end rule_SF_118_1_D

namespace rule_SF_118_1_E

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.SeniorsFamilies.rule_SF_118_1_E x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual entitled to s. 118(1)(a) or (b) whose amount is less than s. 118(1)(d)" = true ∧
    x.premise "individual is entitled to a deduction for the person under s. 118(1)(a) or (b)" = true ∧
    x.premise "individual would also be entitled, but for s. 118(4)(c), to a deduction under s. 118(1)(d) for that person" = true ∧
    x.premise "both `caregiverDAmount` and `spousalOrDepAmount` are pre-rate paragraph B components (before multiplying by appropriatePct A)" = true ∧
    x.defeats "118(4)(c)" = false ∧
    x.invoked "Additional caregiver amount (s. 118(1)(e)): where an individual is entitled to a deduction in respect of a person under s. 118(1)(a) or (b) and would also be entitled, but for s. 118(4)(c), to a deduction under s. 118(1)(d) for that person, the individual may deduct `A` times the amount by which the pre-rate paragraph (d) amount (`caregiverDAmount`, i.e., `$6,883 − E` before multiplying by `A`) exceeds the pre-rate paragraph (a) or (b) amount (`spousalOrDepAmount`, before multiplying by `A`) in respect of the person (non-negative on its own terms via 'exceeds')." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.SeniorsFamilies.rule_SF_118_1_E, and_assoc]

end rule_SF_118_1_E

namespace rule_SF_118_4_A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.SeniorsFamilies.rule_SF_118_4_A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual claiming s. 118(1)(a) or (b)" = true ∧
    x.defeats "118(1)(a)" = false ∧
    x.defeats "118(1)(b)" = false ∧
    x.performed "Single-person limit under s. 118(1)(a) and (b): no amount may be deducted under s. 118(1) because of paras. (a) and (b) (FR resolves EN 'and' as 'en application de l’alinéa (1)a) ou b)', confirming the combined one-person cap) by an individual in a taxation year for more than one other person." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.SeniorsFamilies.rule_SF_118_4_A, and_assoc]

end rule_SF_118_4_A

namespace rule_SF_118_4_A1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.SeniorsFamilies.rule_SF_118_4_A1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual claiming s. 118(1)(b)" = true ∧
    x.premise "another individual deducts under s. 118(1)(a) for the person for the year" = true ∧
    x.premise "throughout the year, the person and that other individual are married or in a common-law partnership and not living separate and apart due to breakdown" = true ∧
    x.defeats "118(1)(b)" = false ∧
    x.performed "No s. 118(1)(b) claim for a spouse claimed under s. 118(1)(a): no amount may be deducted under s. 118(1)(b) by an individual for a taxation year for a person in respect of whom another individual deducts an amount under s. 118(1)(a) for the year, if throughout the year the person and that other individual are married to or in a common-law partnership with each other and not living separate and apart because of breakdown." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.SeniorsFamilies.rule_SF_118_4_A1, and_assoc]

end rule_SF_118_4_A1

namespace rule_SF_118_4_A2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.SeniorsFamilies.rule_SF_118_4_A2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Income read without s. 20(1)(ww) for s. 118(1): for s. 118(1), a reference to income for a year is to be read as income determined as if no amount were deductible under s. 20(1)(ww) (split-income deduction, outside this block)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.SeniorsFamilies.rule_SF_118_4_A2, and_assoc]

end rule_SF_118_4_A2

namespace rule_SF_118_4_B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.SeniorsFamilies.rule_SF_118_4_B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "individuals claiming s. 118(1)(b)" = true ∧
    x.premise "two or more individuals would otherwise qualify under s. 118(1)(b) for the same person or same domestic establishment" = true ∧
    x.premise "for total disallowance of all claimants: those otherwise-entitled individuals fail to agree as to the individual by whom the deduction may be made" = true ∧
    x.defeats "118(1)(b)" = false ∧
    x.performed "One claimant per dependant or domestic establishment under s. 118(1)(b): not more than one individual is entitled to a deduction under s. 118(1)(b) for a taxation year in respect of the same person or the same domestic establishment; if two or more otherwise-entitled individuals fail to agree who claims, no deduction is allowed to any of them." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.SeniorsFamilies.rule_SF_118_4_B, and_assoc]

end rule_SF_118_4_B

namespace rule_SF_118_4_B1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.SeniorsFamilies.rule_SF_118_4_B1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "individuals claiming s. 118(1)(b.1)" = true ∧
    x.premise "two or more individuals would otherwise qualify under s. 118(1)(b.1) for the same child" = true ∧
    x.premise "for total disallowance of all claimants: those otherwise-entitled individuals fail to agree as to the individual by whom the deduction may be made" = true ∧
    x.defeats "118(1)(b.1)" = false ∧
    x.performed "One claimant per infirm child under s. 118(1)(b.1): not more than one individual is entitled to a deduction under s. 118(1)(b.1) for a taxation year in respect of the same child; if two or more otherwise-entitled individuals fail to agree who claims, no deduction is allowed to any of them." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.SeniorsFamilies.rule_SF_118_4_B1, and_assoc]

end rule_SF_118_4_B1

namespace rule_SF_118_4_C

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.SeniorsFamilies.rule_SF_118_4_C x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "any individual claiming s. 118(1)(d)" = true ∧
    x.premise "an individual is entitled to a deduction under s. 118(1)(a) or (b) for the year in respect of the person" = true ∧
    x.defeats "118(1)(d)" = false ∧
    x.performed "No s. 118(1)(d) claim where s. 118(1)(a) or (b) applies: if an individual is entitled to a deduction under s. 118(1)(a) or (b) for a taxation year in respect of any person, no amount may be deducted under s. 118(1)(d) by any individual for the year in respect of that person." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.SeniorsFamilies.rule_SF_118_4_C, and_assoc]

end rule_SF_118_4_C

namespace rule_SF_118_4_D_i

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.SeniorsFamilies.rule_SF_118_4_D_i x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "individuals entitled under s. 118(1)(d) for the same person" = true ∧
    x.premise "more than one individual is entitled to deduct under s. 118(1)(d) for the same person for the year" = true ∧
    x.defeats "118(1)(d)" = false ∧
    x.performed "Shared s. 118(1)(d) caregiver credit cap: where more than one individual is entitled to a deduction under s. 118(1)(d) for a taxation year in respect of the same person, the total of all amounts so deductible for the year shall not exceed the maximum amount that would be so deductible for the year by any one of those individuals if that individual were the only claimant." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.SeniorsFamilies.rule_SF_118_4_D_i, and_assoc]

end rule_SF_118_4_D_i

namespace rule_SF_118_4_D_ii

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.SeniorsFamilies.rule_SF_118_4_D_ii x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "more than one individual is entitled to deduct under s. 118(1)(d) for the same person for the year" = true ∧
    x.premise "the individuals cannot agree as to what portion of the amount each can deduct" = true ∧
    x.invoked "Ministerial apportionment of shared s. 118(1)(d) caregiver credit: where more than one individual is entitled to a deduction under s. 118(1)(d) for a taxation year in respect of the same person and the individuals cannot agree as to what portion of the amount each can so deduct, the Minister may fix the portions." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.SeniorsFamilies.rule_SF_118_4_D_ii, and_assoc]

end rule_SF_118_4_D_ii

namespace rule_SF_118_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.SeniorsFamilies.rule_SF_118_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual required to pay a support amount" = true ∧
    x.premise "individual is required to pay a s. 56.1(4) support amount to spouse/CLP/former spouse/former CLP in respect of the person" = true ∧
    x.premise "(a) lives separate and apart throughout the year due to breakdown, OR (b) claims a s. 60 deduction for a support amount paid to them" = true ∧
    x.defeats "118(1)(a)" = false ∧
    x.defeats "118(1)(b)" = false ∧
    x.defeats "118(1)(b.1)" = false ∧
    x.defeats "118(1)(d)" = false ∧
    x.defeats "118(1)(e)" = false ∧
    x.performed "Support-payer bar on s. 118(1) credits: no amount may be deducted under s. 118(1) in respect of a person where the individual is required to pay a s. 56.1(4) support amount to a spouse, common-law partner, or former spouse or former common-law partner (FR confirms 'ex-époux ou ancien conjoint de fait') in respect of that person and the individual either (a) lives separate and apart from them throughout the year due to marriage/common-law breakdown, or (b) claims a s. 60 deduction for a support amount paid to them. Section 56.1(4) and s. 60 support deduction are outside this block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.SeniorsFamilies.rule_SF_118_5, and_assoc]

end rule_SF_118_5

namespace rule_SF_118_5_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.SeniorsFamilies.rule_SF_118_5_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "if this Act were read without s. 118(5.1), solely because of s. 118(5), no individual would be entitled to a deduction under s. 118(1)(b) or (b.1) for the year in respect of the child" = true ∧
    x.defeats "118(5)" = false ∧
    x.candidate "Non-application of s. 118(5) where no individual could otherwise claim for a child: where, if this Act were read without reference to s. 118(5.1), solely because of the application of s. 118(5), no individual is entitled to a deduction under s. 118(1)(b) or (b.1) for a taxation year in respect of a child, s. 118(5) shall not apply in respect of that child for that taxation year." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.SeniorsFamilies.rule_SF_118_5_1, and_assoc]

end rule_SF_118_5_1

namespace rule_SF_118_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.SeniorsFamilies.rule_SF_118_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "dependent on the individual for support at any time in the year (FR: 'aux besoins de laquelle le particulier subvient')" = true ∧
    x.premise "(a) child or grandchild of the individual or spouse/CLP (no Canadian-residence requirement), OR" = true ∧
    x.premise "(b) parent, grandparent, brother, sister, uncle, aunt, niece, or nephew of the individual or spouse/CLP, if resident in Canada at any time in the year" = true ∧
    x.candidate "For the purposes of s. 118(1)(d), “dependant” of an individual for a taxation year means a person who at any time in the year is dependent on the individual for support (FR: 'aux besoins de laquelle le particulier subvient', emphasizing actual support) and is (a) a child or grandchild of the individual or of the individual's spouse or common-law partner, or (b) a parent, grandparent, brother, sister, uncle, aunt, niece, or nephew — if resident in Canada at any time in the year — of the individual or of the individual's spouse or common-law partner." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.SeniorsFamilies.rule_SF_118_6, and_assoc]

end rule_SF_118_6

namespace rule_SF_118_9_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.SeniorsFamilies.rule_SF_118_9_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "child is born, adopted, or dies in the taxation year" = true ∧
    x.candidate "For greater certainty, in the case of a child who in a taxation year is born, adopted, or dies, the reference to 'throughout the taxation year' in s. 118(1)(b.1)(i) is read as a reference to 'throughout the portion of the taxation year that is after the child's birth or adoption or before the child's death'." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.SeniorsFamilies.rule_SF_118_9_1, and_assoc]

end rule_SF_118_9_1

namespace rule_SF_118_7

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.SeniorsFamilies.rule_SF_118_7 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual" = true ∧
    x.premise "individual computing Part I tax payable for a taxation year" = true ∧
    x.premise "each of the five statutory premium/contribution amounts payable is capped in Expr at its respective Employment Insurance Act, Quebec Act respecting parental insurance, or CPP / provincial pension plan maximum" = true ∧
    x.premise "self-employed QPIP and CPP/provincial plan credits are reduced by amounts deductible under s. 60(g) and s. 60(e), respectively" = true ∧
    x.invoked "Credit for EI and QPIP premiums and CPP/provincial pension plan contributions: in computing Part I tax payable for a taxation year, an individual may deduct `A × B`, where `A` is the appropriate percentage and `B` is the total of (a) employee or self-employment EI premiums payable, not exceeding the EI Act maximum (`lesser(eiPremiums, eiMaxPremiums)`), (a.1) employee QPIP premiums payable, not exceeding the Quebec Act respecting parental insurance maximum (`lesser(qpipEmployee, qpipEmpMax)`), (a.2) the amount, if any (FR: plain 'l’excédent'), by which self-employed QPIP premiums payable (not exceeding the Act maximum) exceed the amount deductible under s. 60(g) (`excess(lesser(qpipSelfEmp, qpipSelfMax), s60gDeduct)`), (b) employee contributions payable under s. 8(1) of the Canada Pension Plan or like contributions under a provincial pension plan (s. 3 CPP), not exceeding the plan maximum (`lesser(cppEmployee, cppEmpMax)`), and (c) the amount by which self-employed CPP or provincial pension plan contributions payable (not exceeding the plan maximum) exceed the amount deductible under s. 60(e) (`excess(lesser(cppSelfEmp, cppSelfMax), s60eDeduct)`). All five statutory caps are encoded directly in Expr; the non-negative excesses in (a.2) and (c) flow from 'exceeds' on its own terms. External statutory maximums and ss. 60(e)/(g) live outside this block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.SeniorsFamilies.rule_SF_118_7, and_assoc]

end rule_SF_118_7

namespace rule_SF_118_01_1_AP

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.SeniorsFamilies.rule_SF_118_01_1_AP x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a) begins at earlier of provincial ministry/licensed-agency registration application and the time, if any, an application related to the adoption is made to a Canadian court (FR: 'requête en adoption')" = true ∧
    x.premise "(b) ends at later of adoption order issued/recognized by a Canadian government and child's start of permanent residence with the individual" = true ∧
    x.candidate "In s. 118.01, “adoption period” for an eligible child of an individual means the period that (a) begins at the earlier of application for registration with a provincial adoption ministry/licensed agency and the time, if any, that an application related to the adoption is made to a Canadian court (bilingual divergence: FR reads narrower 'un tribunal canadien est saisi de la requête en adoption', without 'if any' or 'related to'), and (b) ends at the later of an adoption order issued or recognized by a government in Canada and the time the child first begins to reside permanently with the individual." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.SeniorsFamilies.rule_SF_118_01_1_AP, and_assoc]

end rule_SF_118_01_1_AP

namespace rule_SF_118_01_1_EAE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.SeniorsFamilies.rule_SF_118_01_1_EAE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In s. 118.01, “eligible adoption expense” for an eligible child means an amount paid for expenses incurred during the adoption period for the adoption of that child, including (a) licensed provincial adoption agency fees, (b) court, legal, and administrative expenses related to an adoption order, (c) reasonable and necessary travel and living expenses of the child and adoptive parents, (d) document translation fees, (e) mandatory foreign institution fees, (f) mandatory child immigration expenses, and (g) any other reasonable adoption expenses required by a provincial government or licensed provincial adoption agency." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.SeniorsFamilies.rule_SF_118_01_1_EAE, and_assoc]

end rule_SF_118_01_1_EAE

namespace rule_SF_118_01_1_EC

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.SeniorsFamilies.rule_SF_118_01_1_EC x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "child has not attained age 18 when adoption order is issued or recognized by a government in Canada" = true ∧
    x.candidate "In s. 118.01, “eligible child” of an individual means a child who has not attained age 18 at the time an adoption order is issued or recognized by a government in Canada in respect of the adoption of that child by that individual." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.SeniorsFamilies.rule_SF_118_01_1_EC, and_assoc]

end rule_SF_118_01_1_EC

namespace rule_SF_118_01_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.SeniorsFamilies.rule_SF_118_01_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual adopting an eligible child" = true ∧
    x.premise "claimed for the taxation year that includes the end of the adoption period for an eligible child" = true ∧
    x.premise "credit base B capped at $15,000 and reduced by non-taxable reimbursements/assistance any individual is or was entitled to receive (FR: 'a reçu ou pouvait recevoir') in respect of an amount included in C" = true ∧
    x.invoked "Adoption expense tax credit: in computing Part I tax payable for the taxation year that includes the end of the adoption period for an eligible child, an individual may deduct `A × B`, where `A` is the appropriate percentage and `B` is the lesser of `$15,000` (indexed under s. 117.1, outside this block) and `C − D` (floored at 0 by s. 257), where `C` is total eligible adoption expenses in respect of the eligible child and `D` is total reimbursements or any other form of assistance that any individual is or was entitled to receive (FR divergence: 'a reçu ou pouvait recevoir') in respect of an amount included in computing the value of `C` (excluding amounts included in computing income and not deductible in computing taxable income)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.SeniorsFamilies.rule_SF_118_01_2, and_assoc]

end rule_SF_118_01_2

namespace rule_SF_118_01_3_CAP

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.SeniorsFamilies.rule_SF_118_01_3_CAP x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "individuals entitled to deduct under s. 118.01 for the same eligible child" = true ∧
    x.premise "more than one individual is entitled to deduct under s. 118.01 for the same eligible child in the taxation year" = true ∧
    x.defeats "118.01(2)" = false ∧
    x.performed "Shared adoption expense tax credit cap: where more than one individual is entitled to a deduction under s. 118.01 for a taxation year in respect of the adoption of an eligible child, the total of all amounts so deductible shall not exceed the maximum amount that would be so deductible for the year by any one of those individuals for that child if that individual were the only claimant." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.SeniorsFamilies.rule_SF_118_01_3_CAP, and_assoc]

end rule_SF_118_01_3_CAP

namespace rule_SF_118_01_3_FIX

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.SeniorsFamilies.rule_SF_118_01_3_FIX x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "more than one individual is entitled to deduct under s. 118.01 for the same eligible child in the taxation year" = true ∧
    x.premise "the individuals cannot agree as to what portion of the amount each can deduct" = true ∧
    x.invoked "Ministerial apportionment of adoption expense tax credit: where more than one individual is entitled to a deduction under s. 118.01 for a taxation year in respect of the adoption of an eligible child and the individuals cannot agree as to what portion of the amount each can so deduct, the Minister may fix the portions." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.SeniorsFamilies.rule_SF_118_01_3_FIX, and_assoc]

end rule_SF_118_01_3_FIX

namespace rule_SF_118_041_1_ED

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.SeniorsFamilies.rule_SF_118_041_1_ED x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "housing unit located in Canada (land capped at greater of 1/2 hectare and the portion the individual establishes is necessary for residential use and enjoyment)" = true ∧
    x.premise "(a) owned (jointly or otherwise) at that time by the individual or a trust where the individual is a beneficiary, OR a share of the capital stock of a cooperative housing corporation acquired for the sole purpose of acquiring the right to inhabit the housing unit owned by the corporation" = true ∧
    x.premise "(b) ordinarily inhabited (or reasonably expected to be) at any time in the taxation year by the qualifying individual, or by both the eligible individual and the qualifying individual (where the qualifying individual does not throughout the year own and ordinarily inhabit another housing unit in Canada)" = true ∧
    x.candidate "In s. 118.041, “eligible dwelling” of an individual at any time in a taxation year means a housing unit located in Canada (including subjacent and immediately contiguous land, excluding any portion exceeding the greater of 1/2 hectare and the portion that the individual establishes is necessary for the use and enjoyment of the housing unit as a residence) if (a) the individual (or a trust under which the individual is a beneficiary) owns — whether jointly with another person or otherwise — at that time the housing unit or a share of the capital stock of a cooperative housing corporation acquired for the sole purpose of acquiring the right to inhabit the housing unit owned by the corporation, and (b) it is ordinarily inhabited (or reasonably expected to be ordinarily inhabited) at any time in the taxation year (i) by the individual (if a qualifying individual), or (ii) by the individual and a qualifying individual (if an eligible individual in respect of that qualifying individual, and the qualifying individual does not throughout the year own and ordinarily inhabit another housing unit in Canada)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.SeniorsFamilies.rule_SF_118_041_1_ED, and_assoc]

end rule_SF_118_041_1_ED

namespace rule_SF_118_041_1_EI

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.SeniorsFamilies.rule_SF_118_041_1_EI x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a) spouse or common-law partner of the qualifying individual in the year, OR" = true ∧
    x.premise "(b) except if (c) applies, entitled under s. 118.3(2) for the qualifying individual (or would be if no amount were claimed by the qualifying individual under s. 118.3(1) or by their spouse/CLP under s. 118.8), OR" = true ∧
    x.premise "(c) for a qualifying individual age 65+ before year-end, claimed s. 118(1)(b) or s. 118(1)(d) for a listed relative (EN followed over FR 'particulier déterminé' anomaly), OR could have claimed under cumulative assumptions (A) zero income AND (B) unmarried/not in CLP for (b) AND (C) infirm for s. 118(6) dependant under (d)" = true ∧
    x.defeats "118.3(1)" = false ∧
    x.defeats "118.8" = false ∧
    x.defeats "118(1)(b)" = false ∧
    x.defeats "118(1)(d)" = false ∧
    x.candidate "In s. 118.041, “eligible individual” in respect of a qualifying individual for a taxation year means (a) the qualifying individual's spouse or common-law partner in the year, (b) except if (c) applies, an individual entitled to deduct under s. 118.3(2) for the year in respect of the qualifying individual (or who would be if no amount were claimed for the year by the qualifying individual under s. 118.3(1) or by the qualifying individual's spouse or common-law partner under s. 118.8), or (c) if the qualifying individual has attained age 65 before year-end, an individual who (i) claimed under s. 118(1)(b), or claimed under s. 118(1)(d) where the qualifying individual is a listed relative (parent, grandparent, child, grandchild, brother, sister, aunt, uncle, nephew, or niece of the individual or of the individual's spouse or common-law partner — bilingual anomaly: FR (c)(i)(B) literally prints 'du particulier déterminé ou de son époux ou conjoint de fait', which would refer to the qualifying individual's own relatives; encoding follows EN), or (ii) could have claimed under (i) under the cumulative assumptions that (A) the qualifying individual had no income, AND (B) for (b), the individual were not married and not in a common-law partnership, AND (C) for (d) in respect of a s. 118(6) dependant, the qualifying individual was dependent because of mental or physical infirmity. Section 118.3 is outside this block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.SeniorsFamilies.rule_SF_118_041_1_EI, and_assoc]

end rule_SF_118_041_1_EI

namespace rule_SF_118_041_1_IND

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.SeniorsFamilies.rule_SF_118_041_1_IND x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "248(1)" = false ∧
    x.candidate "In s. 118.041, “individual” does not include a trust (narrowing the s. 248(1) definition SF-248-INDIVIDUAL for the Home Accessibility Tax Credit)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.SeniorsFamilies.rule_SF_118_041_1_IND, and_assoc]

end rule_SF_118_041_1_IND

namespace rule_SF_118_041_1_QE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.SeniorsFamilies.rule_SF_118_041_1_QE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "outlay or expense made or incurred during the year directly attributable to a qualifying renovation of an eligible dwelling of a qualifying individual or an eligible individual in respect of a qualifying individual, and that is the cost of goods acquired or services received during the year (including permits and equipment rental)" = true ∧
    x.premise "excludes all 11 categories (a)–(k): independent property, routine repair/maintenance, appliances, entertainment electronics, housekeeping/outdoor services, financing, value-increase primary purpose, business/property income purpose, unregistered non-arm's-length provider, (j) to the extent reasonably reimbursed otherwise than as assistance from the federal or a provincial government (including a grant, subsidy, forgivable loan, or deduction from tax), and (k) amounts included under s. 118.2 for any taxpayer for any taxation year" = true ∧
    x.candidate "In s. 118.041, “qualifying expenditure” of an individual means an outlay or expense made or incurred during a taxation year directly attributable to a qualifying renovation — of an eligible dwelling of a qualifying individual or an eligible individual in respect of a qualifying individual — (cost of goods acquired or services received during the year, including permits and equipment rental), EXCLUDING (a) property usable independently of the renovation, (b) annual/recurring/routine repair or maintenance, (c) household appliances, (d) electronic home-entertainment devices, (e) housekeeping/security monitoring/gardening/outdoor maintenance or similar services, (f) financing costs, (g) outlays primarily to increase/maintain dwelling value, (h) outlays to earn business/property income, (i) goods/services from a non-arm's-length person unless registered under ETA Part IX, (j) to the extent that the outlay is reasonably reimbursed (other than federal/provincial government assistance), and (k) amounts included under s. 118.2 medical expenses for any taxpayer for any taxation year (s. 118.2 is outside this block)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.SeniorsFamilies.rule_SF_118_041_1_QE, and_assoc]

end rule_SF_118_041_1_QE

namespace rule_SF_118_041_1_QI

abbrev CaseFacts := Findings (Taxpayer)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.SeniorsFamilies.rule_SF_118_041_1_QI.cond.any (evalCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.SeniorsFamilies.rule_SF_118_041_1_QI x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a) attained age 65 before the end of the taxation year (modified on year-of-death by s. 118.041(7)(a)), OR" = true ∧
    x.premise "(b) eligible for s. 118.3 disability tax credit reading the Act without reference to s. 118.3(1)(c) (modified on bankruptcy by s. 118.041(7)(b)-(c))" = true ∧
    x.defeats "118.3(1)(c)" = false ∧
    x.candidate "In s. 118.041, “qualifying individual” for a taxation year means an individual (a) who has attained age 65 before the end of the taxation year, or (b) in respect of whom an amount is deductible, or would be deductible if this Act were read without reference to paragraph 118.3(1)(c), under s. 118.3 disability tax credit (outside this block; modified on death/bankruptcy by s. 118.041(7))." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.SeniorsFamilies.rule_SF_118_041_1_QI, and_assoc]

end rule_SF_118_041_1_QI

namespace rule_SF_118_041_1_QR

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.SeniorsFamilies.rule_SF_118_041_1_QR x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a) enduring nature and integral to the eligible dwelling" = true ∧
    x.premise "(b) undertaken to (i) enable access, mobility, or functionality within the dwelling, OR (ii) reduce risk of harm within or in accessing the dwelling" = true ∧
    x.candidate "In s. 118.041, “qualifying renovation” means a renovation or alteration of an eligible dwelling of a qualifying individual or eligible individual that (a) is of an enduring nature and integral to the eligible dwelling, and (b) is undertaken to (i) enable the qualifying individual to gain access to, or be mobile or functional within, the dwelling, or (ii) reduce the risk of harm to the qualifying individual within or in gaining access to the dwelling. Bilingual note (R. v. Daoust, 2004 SCC 6) in para. (b) of official FR I-3.3.xml (\"travaux de rénovation admissibles\"): in (b)(ii), EN \"reduce the risk of harm\" encompasses non-injury harms whereas FR \"réduire le risque que le particulier déterminé ne se blesse à l’intérieur du logement admissible ou en y accédant\" refers specifically to physical injury; in (b)(i), as a drafting difference, FR renders EN \"be ... functional within\" idiomatically as \"d’y accomplir les tâches de la vie quotidienne\". Under R. v. Daoust, Step 1 identifies the narrower text while Step 2 tests legislative intent; both texts are recorded neutrally and EN is provisionally encoded pending Layer 6 adjudication." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.SeniorsFamilies.rule_SF_118_041_1_QR, and_assoc]

end rule_SF_118_041_1_QR

namespace rule_SF_118_041_2A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.SeniorsFamilies.rule_SF_118_041_2A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "outlay or expense made or incurred by a cooperative housing corporation, condominium corporation (civil law: syndicate of co-owners), or similar entity in respect of a property owned, administered, or managed by it that includes the eligible dwelling" = true ∧
    x.premise "included to the extent of the share of that outlay or expense that is reasonably attributable to the eligible dwelling" = true ∧
    x.premise "(i) the outlay or expense would be a qualifying expenditure of the corporation/entity if it were an individual and the property were an eligible dwelling of that individual" = true ∧
    x.premise "(ii) the corporation/entity has notified, in writing, either the particular individual or, if the particular individual is an eligible individual in respect of a qualifying individual, the qualifying individual, of the share of the outlay or expense attributable to the eligible dwelling" = true ∧
    x.candidate "Cooperative/condominium qualifying expenditure inclusion: for s. 118.041, a qualifying expenditure in respect of an eligible dwelling of a particular qualifying or eligible individual includes an outlay or expense made or incurred by a cooperative housing corporation, a condominium corporation (or, for civil law, a syndicate of co-owners), or a similar entity in respect of a property owned, administered, or managed by that corporation or entity that includes the eligible dwelling, to the extent of the share of that outlay or expense that is reasonably attributable to the eligible dwelling, if (i) the outlay or expense would be a qualifying expenditure of the corporation/entity if it were an individual and the property were an eligible dwelling of that individual, and (ii) the corporation/entity has notified, in writing, either the particular individual or, if the particular individual is an eligible individual in respect of a qualifying individual, the qualifying individual, of the share of the outlay or expense that is attributable to the eligible dwelling." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.SeniorsFamilies.rule_SF_118_041_2A, and_assoc]

end rule_SF_118_041_2A

namespace rule_SF_118_041_2B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.SeniorsFamilies.rule_SF_118_041_2B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "outlay or expense made or incurred by a trust in respect of a property owned by the trust that includes the eligible dwelling" = true ∧
    x.premise "included to the extent of the share of that outlay or expense reasonably attributable to the eligible dwelling, having regard to the amount of outlays or expenses made or incurred in respect of the eligible dwelling (including common areas relevant to more than one eligible dwelling)" = true ∧
    x.premise "(i) the outlay or expense would be a qualifying expenditure of the trust if the trust were an individual (FR: 'personne physique') and the property were an eligible dwelling of that individual" = true ∧
    x.premise "(ii) the trust has notified, in writing, either the particular individual or, if the particular individual is an eligible individual in respect of a qualifying individual, the qualifying individual, of the share of the outlay or expense attributable to the eligible dwelling" = true ∧
    x.candidate "Trust qualifying expenditure inclusion: for s. 118.041, a qualifying expenditure in respect of an eligible dwelling of a particular qualifying or eligible individual includes an outlay or expense made or incurred by a trust in respect of a property owned by the trust that includes the eligible dwelling, to the extent of the share of that outlay or expense that is reasonably attributable to the eligible dwelling, having regard to the amount of the outlays or expenses made or incurred in respect of the eligible dwelling (including, for this purpose, common areas relevant to more than one eligible dwelling), if (i) the outlay or expense would be a qualifying expenditure of the trust if the trust were an individual (FR: 'personne physique', whereas (a)(i) uses 'particulier') and the property were an eligible dwelling of that individual, and (ii) the trust has notified, in writing, either the particular individual or, if the particular individual is an eligible individual in respect of a qualifying individual, the qualifying individual, of the share of the outlay or expense that is attributable to the eligible dwelling." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.SeniorsFamilies.rule_SF_118_041_2B, and_assoc]

end rule_SF_118_041_2B

namespace rule_SF_118_041_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.SeniorsFamilies.rule_SF_118_041_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a qualifying individual or an eligible individual" = true ∧
    x.premise "qualifying individual or eligible individual in respect of an eligible dwelling for the taxation year" = true ∧
    x.premise "credit base B capped at $20,000 (subject to s. 118.041(5)(a) and (b) shared caps)" = true ∧
    x.invoked "Home accessibility tax credit: in computing Part I tax payable for a taxation year in respect of an eligible dwelling, a qualifying individual or eligible individual may deduct `A × B`, where `A` is the appropriate percentage and `B` is the lesser of `$20,000` and the individual's total qualifying expenditures for the eligible dwelling for the year (including co-op/condo and trust shares under s. 118.041(2)(a)-(b); s. 118.041(4) repealed, 2026, c. 3, s. 42)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.SeniorsFamilies.rule_SF_118_041_3, and_assoc]

end rule_SF_118_041_3

namespace rule_SF_118_041_5A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.SeniorsFamilies.rule_SF_118_041_5A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a qualifying individual and all eligible individuals in respect of that qualifying individual" = true ∧
    x.premise "applies across the qualifying individual and all eligible individuals in respect of that qualifying individual for the taxation year" = true ∧
    x.defeats "118.041(3)" = false ∧
    x.performed "Per-qualifying-individual $20,000 cap: for s. 118.041, a maximum of $20,000 of qualifying expenditures for a taxation year in respect of a qualifying individual can be claimed under s. 118.041(3) by the qualifying individual and all eligible individuals in respect of that qualifying individual." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.SeniorsFamilies.rule_SF_118_041_5A, and_assoc]

end rule_SF_118_041_5A

namespace rule_SF_118_041_5B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.SeniorsFamilies.rule_SF_118_041_5B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "qualifying individuals and all eligible individuals in respect of an eligible dwelling" = true ∧
    x.premise "if there is more than one qualifying individual in respect of an eligible dwelling" = true ∧
    x.defeats "118.041(3)" = false ∧
    x.performed "Per-dwelling $20,000 cap: for s. 118.041, if there is more than one qualifying individual in respect of an eligible dwelling, a maximum of $20,000 of qualifying expenditures for a taxation year in respect of the eligible dwelling can be claimed under s. 118.041(3) by the qualifying individuals and all eligible individuals in respect of the qualifying individuals." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.SeniorsFamilies.rule_SF_118_041_5B, and_assoc]

end rule_SF_118_041_5B

namespace rule_SF_118_041_5C

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.SeniorsFamilies.rule_SF_118_041_5C x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "more than one individual is entitled to deduct under s. 118.041(3) for the same qualifying individual or same eligible dwelling" = true ∧
    x.premise "the individuals cannot agree as to what portion of the amount each can deduct" = true ∧
    x.invoked "Ministerial apportionment of home accessibility tax credit: for s. 118.041, if more than one individual is entitled to a deduction under s. 118.041(3) for a taxation year in respect of the same qualifying individual or the same eligible dwelling and the individuals cannot agree as to what portion of the amount each can so deduct, the Minister may fix the portions." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.SeniorsFamilies.rule_SF_118_041_5C, and_assoc]

end rule_SF_118_041_5C

namespace rule_SF_118_041_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.SeniorsFamilies.rule_SF_118_041_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "individual becomes bankrupt in a particular calendar year" = true ∧
    x.candidate "Bankruptcy calendar-year consolidation for s. 118.041(5): despite s. 128(2) (which splits a bankrupt's calendar year into pre- and post-bankruptcy taxation years, outside this block), for s. 118.041(5) any reference to the bankrupt individual's taxation year is deemed a reference to the particular calendar year." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.SeniorsFamilies.rule_SF_118_041_6, and_assoc]

end rule_SF_118_041_6

namespace rule_SF_118_041_7

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.SeniorsFamilies.rule_SF_118_041_7 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a) individual dies in calendar year and would have attained age 65 by year-end" = true ∧
    x.premise "(b) individual becomes a qualifying individual and becomes bankrupt in that calendar year" = true ∧
    x.premise "(c) individual becomes a qualifying individual in a calendar year in which an eligible individual in respect of them becomes bankrupt" = true ∧
    x.candidate "Death and bankruptcy qualifying-status deeming for s. 118.041: (a) an individual who dies during a calendar year and would have attained age 65 if alive at year-end is deemed to have attained age 65 at the beginning of the year; (b) an individual who becomes a qualifying individual and becomes bankrupt in that calendar year is deemed a qualifying individual at the beginning of the year; and (c) an individual who becomes a qualifying individual in a calendar year in which an eligible individual in respect of them becomes bankrupt is deemed a qualifying individual at the beginning of the year." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.SeniorsFamilies.rule_SF_118_041_7, and_assoc]

end rule_SF_118_041_7

namespace rule_SF_118_8

abbrev CaseFacts := Findings (Taxpayer)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.SeniorsFamilies.rule_SF_118_8.cond.any (evalCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.SeniorsFamilies.rule_SF_118_8 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a married individual or common-law partner" = true ∧
    x.premise "individual is married or in a common-law partnership at any time in the taxation year" = true ∧
    x.premise "carve-out: does not apply if living separate and apart from spouse/CLP at year-end and for a period of 90 days commencing in the year due to breakdown of marriage or common-law partnership" = true ∧
    x.invoked "Transfer of unused credits to spouse or common-law partner: an individual who is married or in a common-law partnership at any time in the year (excluding an individual living separate and apart at year-end and for a period of 90 days commencing in the year due to breakdown) may deduct `A + B − C` (floored at 0 by s. 257), where `A` is the s. 118.81 tuition tax credit transferred by the spouse/common-law partner (`tuitionTransferred`), `B` is the spouse/common-law partner's credits deductible under s. 118(1)(b.1) (infirm child caregiver), s. 118(2) (age), s. 118(3) (pension), and s. 118.3(1) (disability) (`eligibleSpouseCredits`), and `C` is the excess, if any, of (a) the spouse/CLP's Part I tax payable claiming only s. 118(1)(c) BPA, s. 118(10) employment, ss. 118.01–118.07, 118.3, 118.61, and 118.7 (`spouseTaxBase`) over (b) the lesser of (i) the spouse/CLP's s. 118.5 tuition credit (`spouseTuition`) and (ii) the spouse/CLP's Part I tax payable after ss. 118–118.07, 118.3, 118.61, and 118.7 (`taxAfterSpecifiedCredits`, the same statutory quantity as B in s. 118.81). Sections 118(2), 118(10), 118.02–118.07 (other than 118.041), 118.3, 118.5, and 118.61 are outside this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.SeniorsFamilies.rule_SF_118_8, and_assoc]

end rule_SF_118_8

namespace rule_SF_118_81

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.SeniorsFamilies.rule_SF_118_81 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "person designates an amount in writing for the purpose of s. 118.8 or s. 118.9" = true ∧
    x.premise "capped at lesser of (a) unused tuition credit up to appropriatePct × $5,000 minus taxAfterSpecifiedCredits and (b) written designated amount" = true ∧
    x.candidate "In this Subdivision (FR: 'la présente sous-section'), “tuition tax credit transferred” for a taxation year by a person to an individual is the lesser of (a) `A − B` (floored at 0 by s. 257), where `A` is the lesser of (i) the person's s. 118.5 tuition tax credit (`tuitionCredit`) and (ii) `appropriatePct × $5,000`, and `B` is the person's Part I tax payable if no amount were deductible under this Division other than under ss. 118 to 118.07, 118.3, 118.61, and 118.7 (`taxAfterSpecifiedCredits`), and (b) the amount designated in writing by the person for s. 118.8 or s. 118.9 (`designatedAmount`). Section 118.5 is outside this block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.SeniorsFamilies.rule_SF_118_81, and_assoc]

end rule_SF_118_81

namespace rule_SF_118_9

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.SeniorsFamilies.rule_SF_118_9 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the sole designated parent or grandparent of an individual" = true ∧
    x.premise "parent or grandparent of the individual is the ONLY person designated in writing by the individual for s. 118.9 for the year" = true ∧
    x.premise "carve-out: does not apply if the individual's spouse or common-law partner deducts an amount under s. 118 or s. 118.8 in respect of the individual for the year" = true ∧
    x.invoked "Transfer of unused tuition tax credit to parent or grandparent: if for a taxation year a parent or grandparent of an individual (other than an individual in respect of whom the individual's spouse or common-law partner deducts an amount under s. 118 or s. 118.8 for the year) is the only person designated in writing by the individual for s. 118.9, the parent or grandparent may deduct the s. 118.81 tuition tax credit transferred by the individual (`tuitionTransferred`)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.SeniorsFamilies.rule_SF_118_9, and_assoc]

end rule_SF_118_9

end CaLaw.Semantics.NextOtherSeniorsFamilies
