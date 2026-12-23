import CaLaw.Rules.Administration
import CaLaw.Semantics.NextOther

namespace CaLaw.Semantics.NextOtherAdministration
open CaLaw.Semantics.NextOther CaLaw.Rules
set_option maxRecDepth 8192
set_option maxHeartbeats 1000000

namespace rule_ITA_150_1

abbrev CaseFacts := Findings (AdminCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.Administration.rule_ITA_150_1.adminCond.any (evalAdminCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.Administration.rule_ITA_150_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer (or legal representative, guardian, or person required by Ministerial written notice)" = true ∧
    x.premise "Subject to subsection 150(1.1) filing exceptions" = true ∧
    x.premise "Return must be in prescribed form and contain prescribed information" = true ∧
    x.premise "Internal carve-outs: para (a) excludes s. 212(5.1)-only revenue, excluded dispositions, and treaty-protected TCP; para (d)(ii)(A) excludes s. 143.2(1) tax shelter businesses from the June 15 extension; para (e) applies where no person under (a), (b), or (d) has filed" = true ∧
    x.defeats "150(1.1)" = false ∧
    x.performed "Subject to subsection 150(1.1), a return of income in prescribed form containing prescribed information shall be filed with the Minister without notice or demand for each taxation year: (a) for a corporation (meeting Canadian residence/business/TCP/tax conditions, excluding corporations whose only Canadian business revenue is subject to s. 212(5.1) tax, excluded dispositions, or treaty-protected TCP dispositions), within 6 months after year-end; (b) for an individual dying after October and on or before the filing-due date, by legal representatives by the later of the ordinary due date and 6 months after death; (c) for an estate or trust, within 90 days after year-end; (d) for any other person, by April 30 (or June 15 if carrying on a business whose expenditures were not primarily s. 143.2(1) tax shelter investments, or cohabiting spouse/partner thereof, or later of ordinary due date and 6 months after spouse's death under (d)(iii)); and (e) where no person described in (a), (b), or (d) has filed, by any person required by Ministerial written notice within a reasonable time. 'Prescribed form/information', 'reasonable time', and external cross-references (ss. 212(5.1), 143.2(1), 122.6, 'excluded disposition') are named gaps." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.Administration.rule_ITA_150_1, and_assoc]

end rule_ITA_150_1

namespace rule_ITA_150_1_1

abbrev CaseFacts := Findings (AdminCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.Administration.rule_ITA_150_1_1.adminCond.any (evalAdminCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.Administration.rule_ITA_150_1_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Subject to subsection 150(1.2)" = true ∧
    x.premise "Taxpayer is a registered charity corporation or an individual not meeting any of subparagraphs (b)(i)-(iv)" = true ∧
    x.defeats "150(1.2)" = false ∧
    x.defeats "150(1)" = false ∧
    x.candidate "Subject to subsection 150(1.2) (named gap), subsection 150(1) does not apply to a taxation year if (a) the taxpayer is a corporation that was a registered charity throughout the year, or (b) the taxpayer is an individual unless (i) Part I tax is payable, (ii) resident with a taxable capital gain or capital property disposition, (iii) non-resident with a taxable capital gain or TCP disposition (other than excluded disposition), or (iv) positive year-end HBP or LLP balance." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.Administration.rule_ITA_150_1_1, and_assoc]

end rule_ITA_150_1_1

namespace rule_ITA_150_2

abbrev CaseFacts := Findings (AdminCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.Administration.rule_ITA_150_2.adminCond.any (evalAdminCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.Administration.rule_ITA_150_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "every person to whom the Minister sends a demand for a return" = true ∧
    x.premise "The Minister has sent a demand for a return" = true ∧
    x.performed "Every person, whether or not liable to pay Part I tax and whether or not a return was filed under subsection 150(1) or (3), shall on demand sent by the Minister file within the reasonable time stipulated in the demand a return of income in prescribed form and containing prescribed information for the designated taxation year. 'Reasonable time', 'prescribed form/information', and subsection 150(3) are named gaps." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.Administration.rule_ITA_150_2, and_assoc]

end rule_ITA_150_2

namespace rule_ITA_152_2

abbrev CaseFacts := Findings (AdminCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.Administration.rule_ITA_152_2.adminCond.any (evalAdminCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.Administration.rule_ITA_152_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The Minister has examined the return" = true ∧
    x.performed "After examination of a return (under subsection 152(1), pilot-ita), the Minister shall send a notice of assessment to the person by whom the return was filed." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.Administration.rule_ITA_152_2, and_assoc]

end rule_ITA_152_2

namespace rule_ITA_152_3_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.Administration.rule_ITA_152_3_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For subsections 152(4), (4.01), (4.2), (4.3), (4.31), (5), and (9), the 'normal reassessment period' for a taxpayer for a taxation year is: (a) 4 years after the earlier of the day of sending of the original assessment notice or original nil-tax notification if at year-end the taxpayer is a mutual fund trust or a corporation other than a Canadian-controlled private corporation; and (b) 3 years after that earlier day in any other case (individuals, CCPCs, other trusts)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.Administration.rule_ITA_152_3_1, and_assoc]

end rule_ITA_152_3_1

namespace rule_ITA_152_4

abbrev CaseFacts := Findings (AdminCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.Administration.rule_ITA_152_4.adminCond.any (evalAdminCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.Administration.rule_ITA_152_4 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "Within the normal reassessment period, or if after it, one of the exceptions in paragraphs (a) through (d) applies" = true ∧
    x.defeats "assessments after the normal reassessment period not falling within paragraphs 152(4)(a)-(d)" = false ∧
    x.invoked "The Minister may at any time make an assessment, reassessment, or additional assessment of Part I tax, interest, or penalties, or issue a nil-tax notification, EXCEPT that an assessment, reassessment, or additional assessment may be made after the taxpayer's normal reassessment period only if: (a)(i) misrepresentation attributable to neglect, carelessness or wilful default, or fraud; (a)(ii) waiver in prescribed form filed within the normal reassessment period; (b)–(b.95) extended 3-year / 36-month / 4-year / 6-year / 10-year windows for loss carrybacks, non-arm's length non-resident/transfer-pricing transactions, unreported real property, undisclosed GAAR/reportable/notifiable transactions, and specified forms; (c)–(c.1) waivers within extended windows; or (d) consequential provincial reassessments (1 year / 90 days). Misrepresentation/neglect/fraud, prescribed forms, and full enumeration of paras (b)-(b.95)/(d) triggers are named gaps (partial coverage)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.Administration.rule_ITA_152_4, and_assoc]

end rule_ITA_152_4

namespace rule_ITA_152_7

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.Administration.rule_ITA_152_7 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.invoked "The Minister is not bound by a return or information supplied by or on behalf of a taxpayer and may, notwithstanding any return or information supplied or if no return has been filed, assess the Part I tax payable (arbitrary/net-worth assessment power)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.Administration.rule_ITA_152_7, and_assoc]

end rule_ITA_152_7

namespace rule_ITA_152_8

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.Administration.rule_ITA_152_8 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "165(1)" = false ∧
    x.defeats "165(3)" = false ∧
    x.defeats "169(1)" = false ∧
    x.defeats "152(4)" = false ∧
    x.candidate "An assessment is, subject to being varied or vacated on an objection (s. 165) or appeal (s. 169) and subject to reassessment, deemed to be valid and binding notwithstanding any error, defect, or omission in the assessment or any related proceeding under the Act." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.Administration.rule_ITA_152_8, and_assoc]

end rule_ITA_152_8

namespace rule_ITA_158

abbrev CaseFacts := Findings (AdminCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.Administration.rule_ITA_158.adminCond.any (evalAdminCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.Administration.rule_ITA_158 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer to whom the Minister mails a notice of assessment" = true ∧
    x.premise "The Minister has mailed a notice of assessment of an amount payable" = true ∧
    x.performed "Where the Minister mails a notice of assessment of any amount payable by a taxpayer, the unpaid part of the assessed amount is payable forthwith by the taxpayer to the Receiver General." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.Administration.rule_ITA_158, and_assoc]

end rule_ITA_158

namespace rule_ITA_161_1

abbrev CaseFacts := Findings (AdminCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.Administration.rule_ITA_161_1.adminCond.any (evalAdminCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.Administration.rule_ITA_161_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer with unpaid taxes after the balance-due day" = true ∧
    x.premise "After the taxpayer's balance-due day for the taxation year" = true ∧
    x.premise "Total taxes payable exceed total amounts paid and applied" = true ∧
    x.performed "Where at any time after a taxpayer's balance-due day for a taxation year (a) total taxes payable under Parts I, I.3, VI, VI.1, and VI.2 exceed (b) total amounts paid and applied on account at or before that time, the taxpayer shall pay to the Receiver General interest at the prescribed rate on the excess for the period it is outstanding. Prescribed rate (Reg 4301) is a named gap." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.Administration.rule_ITA_161_1, and_assoc]

end rule_ITA_161_1

namespace rule_ITA_162_1

abbrev CaseFacts := Findings (AdminCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.Administration.rule_ITA_162_1.adminCond.any (evalAdminCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.Administration.rule_ITA_162_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person who fails to file a return of income as required by subsection 150(1)" = true ∧
    x.premise "Person fails to file a return of income as and when required by subsection 150(1)" = true ∧
    x.premise "Months counted are complete months late, capped at 12" = true ∧
    x.incident "Every person who fails to file a return of income for a taxation year as and when required by subsection 150(1) is liable to a late-filing penalty equal to (a) 5% of unpaid Part I tax when the return was due, plus (b) 1% of that unpaid tax multiplied by the number of complete months late, not exceeding 12 months (maximum 17% of unpaid tax). The typed formula computes 5% x unpaidTax + (1% x unpaidTax) x lesser(months, 12)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.Administration.rule_ITA_162_1, and_assoc]

end rule_ITA_162_1

namespace rule_ITA_162_2

abbrev CaseFacts := Findings (AdminCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.Administration.rule_ITA_162_2.adminCond.any (evalAdminCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.Administration.rule_ITA_162_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a repeat late filer to whom a subsection 150(2) demand was sent" = true ∧
    x.premise "Fails to file as required by subsection 150(1)" = true ∧
    x.premise "Demand sent under subsection 150(2)" = true ∧
    x.premise "Prior penalty payable, before the time of failure, under s. 162(1) or (2) for any of the 3 preceding taxation years" = true ∧
    x.incident "Every person who (a) fails to file a return as required by subsection 150(1), (b) was sent a demand under subsection 150(2), and (c) had, before the time of failure, a penalty payable under subsection 162(1) or (2) for any of the 3 preceding taxation years is liable to a repeated late-filing penalty equal to (d) 10% of unpaid Part I tax when due plus (e) 2% of unpaid tax multiplied by complete months late, not exceeding 20 months (maximum 50% of unpaid tax). The typed formula computes 10% x unpaidTax + (2% x unpaidTax) x lesser(months, 20)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.Administration.rule_ITA_162_2, and_assoc]

end rule_ITA_162_2

namespace rule_ITA_162_7

abbrev CaseFacts := Findings (AdminCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.Administration.rule_ITA_162_7.adminCond.any (evalAdminCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.Administration.rule_ITA_162_7 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person (other than a registered charity) or partnership failing to file an information return or comply with a duty" = true ∧
    x.premise "Person is not a registered charity" = true ∧
    x.premise "Penalty applies in respect of each such failure" = true ∧
    x.premise "No other provision (other than ss. 162(10), 162(10.1), 163(2.22)) sets a penalty for the failure" = true ∧
    x.defeats "failures for which another provision of this Act sets out a penalty" = false ∧
    x.incident "Every person (other than a registered charity) or partnership who fails (a) to file an information return when required or (b) to comply with a duty or obligation under the Act or regulations is liable (except where another provision other than ss. 162(10), 162(10.1), or 163(2.22) sets a penalty), for each such failure, to a penalty equal to the greater of $100 and $25 multiplied by the number of days the failure continues, not exceeding 100 days (floor $100, cap $2,500). The typed formula computes greater(100, 25 x lesser(days, 100))." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.Administration.rule_ITA_162_7, and_assoc]

end rule_ITA_162_7

namespace rule_ITA_163_1_1

abbrev CaseFacts := Findings (AdminCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.Administration.rule_ITA_163_1_1.adminCond.any (evalAdminCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.Administration.rule_ITA_163_1_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person liable to a repeated failure-to-report penalty under subsection 163(1)" = true ∧
    x.premise "Person is liable to a penalty under subsection 163(1) (pilot-ita)" = true ∧
    x.incident "Sets the amount of the repeated failure-to-report penalty imposed by subsection 163(1) (encoded in pilot-ita): equal to the lesser of (a) 10% of the unreported amount and (b) 0.5 x (A − B), where A is the total amounts that would be determined under paragraphs 163(2)(a)–(g) if subsection 163(2) applied to the unreported amount and B is any amount deducted or withheld under subsection 153(1) (pilot-ita) that may reasonably be considered to be in respect of the unreported amount. The typed formula computes lesser(10% x unreported, 50% x (understatedTax − withheldTax)) directly as written; the s. 257 nil floor, 'may reasonably be considered to be', and paras 163(2)(a)-(g) computation of A are named gaps." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.Administration.rule_ITA_163_1_1, and_assoc]

end rule_ITA_163_1_1

namespace rule_ITA_164_1A

abbrev CaseFacts := Findings (AdminCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.Administration.rule_ITA_164_1A.adminCond.any (evalAdminCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.Administration.rule_ITA_164_1A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "Return of income for the taxation year is filed within 3 years from the end of the year" = true ∧
    x.invoked "If a taxpayer's return of income for a taxation year is filed within 3 years from the end of the year, the Minister may (discretionary power), before sending the notice of assessment, refund specified amounts under subparagraphs (i) and (ii), including qualifying refundable credits (ss. 127.1, 125.4–125.6), and, on or after sending the notice of assessment under subparagraph (iii), refund any overpayment only to the extent it was not refunded under subparagraph (i) or (ii). Unencoded overpayment and credit definitions (ss. 164(7), 127.1, 125.4–125.6) are named gaps." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.Administration.rule_ITA_164_1A, and_assoc]

end rule_ITA_164_1A

namespace rule_ITA_164_1B

abbrev CaseFacts := Findings (AdminCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.Administration.rule_ITA_164_1B.adminCond.any (evalAdminCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.Administration.rule_ITA_164_1B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "Return of income for the taxation year is filed within 3 years from the end of the year" = true ∧
    x.premise "Written application for the refund is made by the taxpayer within the s. 152(4) period (read without paragraph 152(4)(a))" = true ∧
    x.performed "If a taxpayer's return of income for a taxation year is filed within 3 years from the end of the year, the Minister shall, with all due dispatch, make the subparagraph 164(1)(a)(iii) post-assessment overpayment refund if the taxpayer applies in writing within the Minister's subsection 152(4) assessment period (reading s. 152(4) without paragraph 152(4)(a)). 'With all due dispatch' and unencoded overpayment definitions (s. 164(7)) are named gaps." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.Administration.rule_ITA_164_1B, and_assoc]

end rule_ITA_164_1B

namespace rule_ITA_165_1

abbrev CaseFacts := Findings (AdminCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.Administration.rule_ITA_165_1.adminCond.any (evalAdminCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.Administration.rule_ITA_165_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer who objects to an assessment under Part I" = true ∧
    x.premise "Notice of objection is in writing setting out reasons and all relevant facts" = true ∧
    x.premise "Served within 90 days after sending of notice of assessment (or, for an assessment in respect of a taxation year of an individual or graduated rate estate, the later of 1 year after filing-due date and 90 days)" = true ∧
    x.invoked "A taxpayer who objects to a Part I assessment may serve on the Minister a written notice of objection setting out the reasons and all relevant facts: (a) for an assessment in respect of a taxation year of an individual (other than a trust) or graduated rate estate, on or before the later of 1 year after the filing-due date for the year and 90 days after sending of the notice of assessment; and (b) in any other case (corporations, other trusts, or non-taxation-year assessments), on or before 90 days after sending of the notice of assessment." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.Administration.rule_ITA_165_1, and_assoc]

end rule_ITA_165_1

namespace rule_ITA_165_3

abbrev CaseFacts := Findings (AdminCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.Administration.rule_ITA_165_3.adminCond.any (evalAdminCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.Administration.rule_ITA_165_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "The Minister has received a notice of objection under section 165" = true ∧
    x.performed "On receipt of a notice of objection under section 165, the Minister shall with all due dispatch reconsider the assessment and vacate, confirm, or vary the assessment or reassess, and notify the taxpayer in writing of the action. 'With all due dispatch' is a case-law timing standard (named gap)." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.Administration.rule_ITA_165_3, and_assoc]

end rule_ITA_165_3

namespace rule_ITA_166_1_1

abbrev CaseFacts := Findings (AdminCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.Administration.rule_ITA_166_1_1.adminCond.any (evalAdminCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.Administration.rule_ITA_166_1_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer who missed the deadline to object or make a s. 245(6) request" = true ∧
    x.premise "Time limited by section 165 or subsection 245(6) has expired without service/request" = true ∧
    x.invoked "Where no notice of objection under section 165 or consequential GAAR request under subsection 245(6) (ita-anti-avoidance) was served/made within time, the taxpayer may apply to the Minister to extend the time for serving the objection or making the request." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.Administration.rule_ITA_166_1_1, and_assoc]

end rule_ITA_166_1_1

namespace rule_ITA_166_1_7

abbrev CaseFacts := Findings (AdminCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.Administration.rule_ITA_166_1_7.adminCond.any (evalAdminCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.Administration.rule_ITA_166_1_7 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "Application made within 1 year after expiration of the time limit" = true ∧
    x.premise "Taxpayer satisfies all three prongs of paragraph (b)" = true ∧
    x.defeats "166.1(1)" = false ∧
    x.candidate "Application gate for subsection 166.1(1) extensions: no extension application shall be granted unless (a) made within 1 year after expiration of the statutory time limit, and (b) the taxpayer demonstrates (i) inability to act / instruct another OR bona fide intention to object/request within time, (ii) it would be just and equitable to grant the application, and (iii) the application was made as soon as circumstances permitted. 'Bona fide intention', 'just and equitable', and 'as soon as circumstances permitted' are case-law judgment calls (named gaps)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.Administration.rule_ITA_166_1_7, and_assoc]

end rule_ITA_166_1_7

namespace rule_ITA_169_1

abbrev CaseFacts := Findings (AdminCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.Administration.rule_ITA_169_1.adminCond.any (evalAdminCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.Administration.rule_ITA_169_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer who has served a notice of objection under section 165" = true ∧
    x.premise "Taxpayer has served a notice of objection under section 165" = true ∧
    x.premise "Either Minister confirmed/reassessed or 90 days elapsed without notice" = true ∧
    x.premise "If notice has been sent to the taxpayer under section 165 that the Minister has confirmed the assessment or reassessed, the appeal (under section 169) is not instituted after the expiration of 90 days from the day that notice was sent" = true ∧
    x.invoked "Where a taxpayer has served a notice of objection under section 165, the taxpayer may appeal to the Tax Court of Canada to vacate or vary the assessment after either (a) the Minister confirms or reassesses, or (b) 90 days have elapsed after service without Ministerial notice of action; however, no appeal may be instituted more than 90 days after notice of confirmation or reassessment is sent under section 165." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.Administration.rule_ITA_169_1, and_assoc]

end rule_ITA_169_1

namespace rule_ITA_220_3_1

abbrev CaseFacts := Findings (AdminCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.Administration.rule_ITA_220_3_1.adminCond.any (evalAdminCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.Administration.rule_ITA_220_3_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "Within 10 calendar years after the end of the taxation year or fiscal period (or application made within that 10-year window)" = true ∧
    x.invoked "Taxpayer relief power: on or before 10 calendar years after the end of a taxation year (or partnership fiscal period), or on application made on or before that day, the Minister may waive or cancel all or any portion of any penalty or interest otherwise payable under the Act for that year/period, and notwithstanding subsections 152(4) to (5), any necessary assessment of interest and penalties shall be made. Discretionary relief criteria live outside the statute in CRA administrative guidelines (IC07-1R1) and judicial review reasonableness case law (named gap)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.Administration.rule_ITA_220_3_1, and_assoc]

end rule_ITA_220_3_1

namespace rule_ITA_230_4

abbrev CaseFacts := Findings (AdminCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.Administration.rule_ITA_230_4.adminCond.any (evalAdminCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.Administration.rule_ITA_230_4 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "every person required by section 230 to keep records and books of account" = true ∧
    x.premise "Person is required by section 230 to keep records and books of account" = true ∧
    x.performed "Every person required by section 230 (subsection 230(1), pilot-ita) to keep records and books of account shall retain (a) records with a prescribed retention period (with supporting accounts and vouchers) for the prescribed period, and (b) all other records and books of account (with supporting accounts and vouchers) until the expiration of 6 years from the end of the last taxation year to which they relate. Prescribed retention periods (Reg. 5800) and 'necessary to verify' are named gaps." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.Administration.rule_ITA_230_4, and_assoc]

end rule_ITA_230_4

namespace rule_ITA_231_2_1

abbrev CaseFacts := Findings (AdminCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.Administration.rule_ITA_231_2_1.adminCond.any (evalAdminCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.Administration.rule_ITA_231_2_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "Subject to subsection 231.2(2) judicial authorization for unnamed persons" = true ∧
    x.premise "Purpose relates to administration/enforcement of the Act, listed international agreement, or tax treaty" = true ∧
    x.defeats "231.2(2)" = false ∧
    x.invoked "Notwithstanding any other provision of the Act, subject to subsection 231.2(2) (unnamed persons judicial authorization, named gap), the Minister may for any purpose related to the administration or enforcement of the Act (including collection), a listed international agreement, or (for greater certainty) a tax treaty, by notice sent/served under subsection 231.2(1.1), require any person to provide within a stipulated reasonable time (a) any information or additional information (including a return) or (b) any document. 'Reasonable time', the administration/enforcement purpose standard, and service rules in s. 231.2(1.1) are named gaps." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.Administration.rule_ITA_231_2_1, and_assoc]

end rule_ITA_231_2_1

end CaLaw.Semantics.NextOtherAdministration
