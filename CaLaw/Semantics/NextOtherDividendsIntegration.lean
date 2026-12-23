import CaLaw.Rules.DividendsIntegration
import CaLaw.Semantics.NextOther

namespace CaLaw.Semantics.NextOtherDividendsIntegration
open CaLaw.Semantics.NextOther CaLaw.Rules
set_option maxRecDepth 8192
set_option maxHeartbeats 1000000

namespace rule_DIV_248_ACTIVE_BUS

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_248_ACTIVE_BUS x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In this Act, 'active business', in relation to any business carried on by a taxpayer resident in Canada, means any business carried on by the taxpayer other than a specified investment business or a personal services business." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_248_ACTIVE_BUS, and_assoc]

end rule_DIV_248_ACTIVE_BUS

namespace rule_DIV_248_ACB

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_248_ACB x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In this Act, 'adjusted cost base' has the meaning assigned by section 54 (outside this block)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_248_ACB, and_assoc]

end rule_DIV_248_ACB

namespace rule_DIV_248_AII

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_248_AII x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In this Act, 'aggregate investment income' has the meaning assigned by subsection 129(4)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_248_AII, and_assoc]

end rule_DIV_248_AII

namespace rule_DIV_248_ACL

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_248_ACL x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In this Act, 'allowable capital loss' has the meaning assigned by section 38 (outside this block)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_248_ACL, and_assoc]

end rule_DIV_248_ACL

namespace rule_DIV_248_AMOUNT

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_248_AMOUNT x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In this Act, 'amount' means money, rights or things expressed in terms of the amount of money or the value in terms of money of the right or thing, except that for stock dividends: (a) notwithstanding paragraph (b), where subsection 112(2.1), 112(2.2) or 112(2.4), section 187.2 or 187.3, or subsection 258(3) or 258(5) applies, the amount is the greater of the paid-up capital increase and the fair market value at payment; (b) where section 191.1 applies, the amount is that greater-of for Part VI.1 and the paid-up capital increase for any other purpose; and (c) in any other case, the amount is the paid-up capital increase." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_248_AMOUNT, and_assoc]

end rule_DIV_248_AMOUNT

namespace rule_DIV_248_ASSESSMENT

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_248_ASSESSMENT x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In this Act, 'assessment' includes a reassessment." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_248_ASSESSMENT, and_assoc]

end rule_DIV_248_ASSESSMENT

namespace rule_DIV_248_BAL_DUE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_248_BAL_DUE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In this Act, 'balance-due day' of a taxpayer for a taxation year means: (a) for a trust, 90 days after year-end (subject to special s. 249(4)(a) / s. 132.11(1)(a) rules in subpara (a)(i)(A)-(C)); (b) for an individual who died after October in the year and before May in the following year, 6 months after the day of death; (c) for any other individual, April 30 in the following year; and (d) for a corporation, (i) 3 months after year-end if (A) a s. 125 amount was deducted for the current or preceding year, (B) it was a CCPC throughout the current year, and (C) prior-year taxable income (before SFTC; combined with associated corporations if associated) did not exceed the business limit(s), or (ii) 2 months after year-end in any other case." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_248_BAL_DUE, and_assoc]

end rule_DIV_248_BAL_DUE

namespace rule_DIV_248_BANKRUPT

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_248_BANKRUPT x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In this Act, 'bankrupt' has the meaning assigned by the Bankruptcy and Insolvency Act." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_248_BANKRUPT, and_assoc]

end rule_DIV_248_BANKRUPT

namespace rule_DIV_248_BUSINESS

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_248_BUSINESS x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In this Act, 'business' includes a profession, calling, trade, manufacture or undertaking of any kind whatever and, except for the purposes of paragraph 18(2)(c), section 54.2, subsection 95(1) and paragraph 110.6(14)(f), an adventure or concern in the nature of trade, but does not include an office or employment." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_248_BUSINESS, and_assoc]

end rule_DIV_248_BUSINESS

namespace rule_DIV_248_CCPC

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_248_CCPC x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In this Act, 'Canadian-controlled private corporation' has the meaning assigned by subsection 125(7) (encoded in ita-corp-basics)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_248_CCPC, and_assoc]

end rule_DIV_248_CCPC

namespace rule_DIV_248_CAP_DIV

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_248_CAP_DIV x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In this Act, 'capital dividend' has the meaning assigned by section 83." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_248_CAP_DIV, and_assoc]

end rule_DIV_248_CAP_DIV

namespace rule_DIV_248_CAP_GAIN

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_248_CAP_GAIN x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In this Act, 'capital gain' for a taxation year from the disposition of any property has the meaning assigned by section 39 (outside this block)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_248_CAP_GAIN, and_assoc]

end rule_DIV_248_CAP_GAIN

namespace rule_DIV_248_CAP_LOSS

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_248_CAP_LOSS x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In this Act, 'capital loss' for a taxation year from the disposition of any property has the meaning assigned by section 39 (outside this block)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_248_CAP_LOSS, and_assoc]

end rule_DIV_248_CAP_LOSS

namespace rule_DIV_248_CAP_PROP

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_248_CAP_PROP x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In this Act, 'capital property' has the meaning assigned by section 54 (outside this block)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_248_CAP_PROP, and_assoc]

end rule_DIV_248_CAP_PROP

namespace rule_DIV_248_CLP

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_248_CLP x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In this Act, 'common-law partner', with respect to a taxpayer at any time, means a person who cohabits at that time in a conjugal relationship with the taxpayer and has so cohabited throughout the 12-month period that ends at that time, or would be the parent of a child of whom the taxpayer is a parent (with a 90-day breakdown cessation rule)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_248_CLP, and_assoc]

end rule_DIV_248_CLP

namespace rule_DIV_248_CORPORATION

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_248_CORPORATION x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In this Act, 'corporation' includes an incorporated company." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_248_CORPORATION, and_assoc]

end rule_DIV_248_CORPORATION

namespace rule_DIV_248_DSE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_248_DSE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In this Act, 'designated stock exchange' means a stock exchange, or that part of a stock exchange, for which a designation by the Minister of Finance under section 262 is in effect." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_248_DSE, and_assoc]

end rule_DIV_248_DSE

namespace rule_DIV_248_DIVIDEND

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_248_DIVIDEND x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In this Act, 'dividend' includes a stock dividend (other than a stock dividend that is paid to a corporation or to a mutual fund trust by a non-resident corporation)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_248_DIVIDEND, and_assoc]

end rule_DIV_248_DIVIDEND

namespace rule_DIV_248_DRA

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_248_DRA x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "112(2.3)" = false ∧
    x.candidate "In this Act, 'dividend rental arrangement', of a person or partnership, means: (a) any arrangement where it can reasonably be considered that (i) the main reason was to enable the person to receive a dividend on a share (other than a prescribed share, a paragraph (e) term preferred share, or a s. 15(3) deemed dividend) and (ii) someone other than that person bears the risk of loss or enjoys the opportunity for gain or profit with respect to the share in any material respect; (b) for greater certainty, any arrangement under which a corporation receives a taxable dividend that would be deductible if this Act were read without reference to subsection 112(2.3) and the corporation (or a partnership of which it is a member) is obligated to pay a s. 260(5.1) dividend-compensation amount; (b.1) any specified hedging transaction in respect of a DRA share; and (c) any synthetic equity arrangement (other than a specified hedging transaction) in respect of a DRA share. (Paragraph (d) was repealed by 2026, c. 3, s. 94.)" = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_248_DRA, and_assoc]

end rule_DIV_248_DRA

namespace rule_DIV_248_FARM_LOSS

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_248_FARM_LOSS x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In this Act, 'farm loss' has the meaning assigned by subsection 111(8) (outside this block)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_248_FARM_LOSS, and_assoc]

end rule_DIV_248_FARM_LOSS

namespace rule_DIV_248_FILING_DUE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_248_FILING_DUE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In this Act, 'filing-due date' for a taxation year of a taxpayer means the day on or before which the taxpayer's return of income under Part I for the year is required to be filed or would be required to be filed if tax under that Part were payable by the taxpayer for the year." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_248_FILING_DUE, and_assoc]

end rule_DIV_248_FILING_DUE

namespace rule_DIV_248_FA

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_248_FA x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In this Act, 'foreign affiliate' has the meaning assigned by subsection 95(1) (outside this block)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_248_FA, and_assoc]

end rule_DIV_248_FA

namespace rule_DIV_248_INDIVIDUAL

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_248_INDIVIDUAL x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In this Act, 'individual' means a person other than a corporation." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_248_INDIVIDUAL, and_assoc]

end rule_DIV_248_INDIVIDUAL

namespace rule_DIV_248_INS_CORP

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_248_INS_CORP x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In this Act, 'insurance corporation' means a corporation that carries on an insurance business." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_248_INS_CORP, and_assoc]

end rule_DIV_248_INS_CORP

namespace rule_DIV_248_INV_CORP

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_248_INV_CORP x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In this Act, 'investment corporation' has the meaning assigned by subsection 130(3) (outside this block)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_248_INV_CORP, and_assoc]

end rule_DIV_248_INV_CORP

namespace rule_DIV_248_LICD

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_248_LICD x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In this Act, 'life insurance capital dividend' has the meaning assigned by subsection 83(2.1)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_248_LICD, and_assoc]

end rule_DIV_248_LICD

namespace rule_DIV_248_LIP

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_248_LIP x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In this Act, 'life insurance policy' has the meaning assigned by subsection 138(12) (outside this block)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_248_LIP, and_assoc]

end rule_DIV_248_LIP

namespace rule_DIV_248_MINISTER

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_248_MINISTER x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In this Act, 'Minister' means the Minister of National Revenue." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_248_MINISTER, and_assoc]

end rule_DIV_248_MINISTER

namespace rule_DIV_248_MIC

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_248_MIC x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In this Act, 'mortgage investment corporation' has the meaning assigned by subsection 130.1(6) (outside this block)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_248_MIC, and_assoc]

end rule_DIV_248_MIC

namespace rule_DIV_248_MFC

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_248_MFC x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In this Act, 'mutual fund corporation' has the meaning assigned by subsection 131(8) (outside this block)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_248_MFC, and_assoc]

end rule_DIV_248_MFC

namespace rule_DIV_248_MFT

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_248_MFT x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In this Act, 'mutual fund trust' has the meaning assigned by subsection 132(6) (outside this block)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_248_MFT, and_assoc]

end rule_DIV_248_MFT

namespace rule_DIV_248_NCL

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_248_NCL x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In this Act, 'non-capital loss' has the meaning assigned by subsection 111(8) (outside this block)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_248_NCL, and_assoc]

end rule_DIV_248_NCL

namespace rule_DIV_248_NONRES

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_248_NONRES x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In this Act, 'non-resident' means not resident in Canada." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_248_NONRES, and_assoc]

end rule_DIV_248_NONRES

namespace rule_DIV_248_NRO

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_248_NRO x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In this Act, 'non-resident-owned investment corporation' has the meaning assigned by subsection 133(8) (outside this block)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_248_NRO, and_assoc]

end rule_DIV_248_NRO

namespace rule_DIV_248_PERSON

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_248_PERSON x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In this Act, 'person', or any word or expression descriptive of a person, includes any corporation, and any entity exempt because of subsection 149(1) from tax under Part I on all or part of its taxable income, and the heirs, executors, liquidators of a succession, administrators or other legal representatives of such a person, according to the law of that part of Canada to which the context extends." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_248_PERSON, and_assoc]

end rule_DIV_248_PERSON

namespace rule_DIV_248_PREF_SHARE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_248_PREF_SHARE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In this Act, 'preferred share' means a share other than a common share." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_248_PREF_SHARE, and_assoc]

end rule_DIV_248_PREF_SHARE

namespace rule_DIV_248_PRESCRIBED

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_248_PRESCRIBED x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In this Act, 'prescribed' means (a) for a form, information on a form, or manner of filing a form, authorized by the Minister, (a.1) for making or filing an election, authorized by the Minister, and (b) in any other case, prescribed by regulation or determined in accordance with rules prescribed by regulation." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_248_PRESCRIBED, and_assoc]

end rule_DIV_248_PRESCRIBED

namespace rule_DIV_248_PROPERTY

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_248_PROPERTY x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In this Act, 'property' means property of any kind whatever whether real or personal, immovable or movable, tangible or intangible, or corporeal or incorporeal and, without restricting the generality of the foregoing, includes (a) a right of any kind whatever, a share or a chose in action, (b) unless a contrary intention is evident, money, (c) a timber resource property, (d) the work in progress of a business that is a profession, and (e) the goodwill of a business, as referred to in subsection 13(34)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_248_PROPERTY, and_assoc]

end rule_DIV_248_PROPERTY

namespace rule_DIV_248_REGULATION

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_248_REGULATION x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In this Act, 'regulation' means a regulation made by the Governor in Council under this Act." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_248_REGULATION, and_assoc]

end rule_DIV_248_REGULATION

namespace rule_DIV_248_RFI

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_248_RFI x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In this Act, 'restricted financial institution' means (a) a bank, (b) a corporation licensed or otherwise authorized under Canadian or provincial law to carry on in Canada the business of offering trustee services to the public, (c) a credit union, (d) an insurance corporation, (e) a corporation whose principal business is lending money to arm's-length persons or purchasing debt obligations issued by such persons (or a combination thereof), (e.1) a corporation described in paragraph (g) of 'financial institution' in subsection 181(1), or (f) a corporation controlled by one or more corporations described in any of paragraphs (a) to (e.1)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_248_RFI, and_assoc]

end rule_DIV_248_RFI

namespace rule_DIV_248_SHARE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_248_SHARE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In this Act, 'share', except as the context otherwise requires, means a share or a fraction of a share of the capital stock of a corporation and, for greater certainty, includes a share of the capital of a cooperative corporation (s. 136(2)), a share of the capital of an agricultural cooperative corporation (s. 135.1(1)), and a share of the capital of a credit union." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_248_SHARE, and_assoc]

end rule_DIV_248_SHARE

namespace rule_DIV_248_SHAREHOLDER

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_248_SHAREHOLDER x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In this Act, 'shareholder' includes a member or other person entitled to receive payment of a dividend." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_248_SHAREHOLDER, and_assoc]

end rule_DIV_248_SHAREHOLDER

namespace rule_DIV_248_SFI

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_248_SFI x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In this Act, 'specified financial institution', at any time, means (a) a bank, (b) a Canadian/provincial licensed trustee services corporation, (c) a credit union, (d) an insurance corporation, (e) a corporation whose principal business is lending money to arm's-length persons or purchasing their debt obligations (or both), (e.1) a corporation described in paragraph (g) of 'financial institution' in s. 181(1), (f) a corporation controlled (>50% fully voting issued share capital) by one or more corporations in paras (a) to (e.1), or (g) a corporation related to a corporation in paras (a) to (f), other than a para (e) or (e.1) corporation whose principal business is factoring trade accounts receivable that (i) were acquired from a related person, (ii) arose in an active business of a related business entity, and (iii) were never held by an unrelated person." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_248_SFI, and_assoc]

end rule_DIV_248_SFI

namespace rule_DIV_248_SFTC

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_248_SFTC x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In this Act, 'specified future tax consequence' for a taxation year means: (a) the consequence of the deduction or exclusion of an amount referred to in paragraph 161(7)(a); (b) the consequence of a s. 66(12.73) reduction of an amount purported to be renounced under s. 66(12.6) or (12.601) because of s. 66(12.66), determined as if the purported renunciation would (but for s. 66(12.73)) have been effective only where all six conditions (i)-(vi) (Jan-Mar renunciation, effective Dec 31 of preceding year, flow-through share agreement in preceding year, amount within net consideration, paras 66(12.66)(c)-(d) met, prescribed form filed before May) are met; and (c) the consequence of an adjustment or reduction described in subsection 161(6.1)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_248_SFTC, and_assoc]

end rule_DIV_248_SFTC

namespace rule_DIV_248_SCCPC

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_248_SCCPC x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "248(1)" = false ∧
    x.candidate "In this Act, 'substantive CCPC' means a private corporation (other than a Canadian-controlled private corporation) that (a) is controlled, directly or indirectly in any manner whatever, by one or more individuals resident in Canada, or (b) would, if each share of the capital stock of a corporation owned by a Canadian resident individual were owned by a particular individual, be controlled by the particular individual." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_248_SCCPC, and_assoc]

end rule_DIV_248_SCCPC

namespace rule_DIV_248_SDA

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_248_SDA x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "248(1)" = false ∧
    x.candidate "In this Act, 'synthetic disposition arrangement', in respect of a property owned by a taxpayer, means one or more agreements or other arrangements that (a) are entered into by the taxpayer or by a non-arm's-length person or partnership, (b) have the effect, or would have the effect if entered into by the taxpayer instead of the person or partnership, of eliminating all or substantially all the taxpayer's risk of loss and opportunity for gain or profit in respect of the property for a definite or indefinite period, and (c) for any agreement or arrangement entered into by a non-arm's-length person or partnership, can reasonably be considered to have been entered into, in whole or in part, with the purpose of obtaining the effect in paragraph (b)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_248_SDA, and_assoc]

end rule_DIV_248_SDA

namespace rule_DIV_248_SDP

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_248_SDP x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In this Act, 'synthetic disposition period', of a synthetic disposition arrangement, means the definite or indefinite period of time during which the synthetic disposition arrangement has the effect, or would have the effect, of eliminating all or substantially all of the taxpayer's risk of loss and opportunity for gain or profit." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_248_SDP, and_assoc]

end rule_DIV_248_SDP

namespace rule_DIV_248_TCG

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_248_TCG x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In this Act, 'taxable capital gain' has the meaning assigned by section 38 (outside this block)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_248_TCG, and_assoc]

end rule_DIV_248_TCG

namespace rule_DIV_248_TAXABLE_INC

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_248_TAXABLE_INC x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In this Act, 'taxable income' has the meaning assigned by subsection 2(2), except that in no case may a taxpayer's taxable income be less than nil." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_248_TAXABLE_INC, and_assoc]

end rule_DIV_248_TAXABLE_INC

namespace rule_DIV_248_TIEC

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_248_TIEC x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In this Act, 'taxable income earned in Canada' means a taxpayer's taxable income earned in Canada determined in accordance with Division D of Part I, except that in no case may a taxpayer's taxable income earned in Canada be less than nil." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_248_TIEC, and_assoc]

end rule_DIV_248_TIEC

namespace rule_DIV_248_TAXPAYER

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_248_TAXPAYER x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In this Act, 'taxpayer' includes any person whether or not liable to pay tax." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_248_TAXPAYER, and_assoc]

end rule_DIV_248_TAXPAYER

namespace rule_DIV_248_TRUST

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_248_TRUST x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In this Act, 'trust' has the meaning assigned by subsection 104(1) and, unless the context otherwise requires, includes an estate." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_248_TRUST, and_assoc]

end rule_DIV_248_TRUST

namespace rule_DIV_89_1_ATI

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_89_1_ATI.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_89_1_ATI x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "atiBaseA = taxable income for the year (or 0 if deposit insurance corporation)" = true ∧
    x.premise "sbdGrossedUpB = s. 125(1) deduction × (100 / s. 125(1) rate)" = true ∧
    x.premise "ccpcAiiCapC = min(aggregate investment income, taxable income) if CCPC, else 0" = true ∧
    x.premise "floored at nil via s. 257 (no 'positive or negative' clause, unlike GRIP)" = true ∧
    x.candidate "In this Subdivision, 'adjusted taxable income' of a corporation for a taxation year is the amount determined by the formula A - B - C (floored at nil by s. 257), where A is taxable income (or nil for a deposit insurance corporation), B is the s. 125(1) deduction multiplied by (100 / s. 125(1) deduction rate), and C is, for a CCPC, the lesser of its aggregate investment income and taxable income (otherwise nil)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_89_1_ATI, and_assoc]

end rule_DIV_89_1_ATI

namespace rule_DIV_89_1_CAN_CORP

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_89_1_CAN_CORP x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In this Subdivision (and Act-wide via s. 248(1)), 'Canadian corporation' at any time means a corporation resident in Canada at that time that was (a) incorporated in Canada or (b) resident in Canada throughout the period beginning June 18, 1971 and ending at that time; for greater certainty, a corporation formed by amalgamation, merger, plan of arrangement or reorganization (otherwise than by acquisition of property pursuant to a purchase or distribution on winding-up) qualifies under (a) only if the reorganization took place under Canadian or provincial law and each predecessor was a Canadian corporation immediately before." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_89_1_CAN_CORP, and_assoc]

end rule_DIV_89_1_CAN_CORP

namespace rule_DIV_89_1_CDA

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_89_1_CDA.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_89_1_CDA x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "period starts at the beginning of its first taxation year that BEGAN after the corporation last became a private corporation and that ENDED after 1971, and ends immediately before the particular time" = true ∧
    x.premise "each component (a) through (h) carries its own non-negativity floor where stated in s. 89(1)" = true ∧
    x.premise "Bilingual discrepancy (EN vs FR): FR paragraph (e) carries a stray subtraction clause ('sur le total des dividendes en capital devenus payables...') before paragraphs (f)-(h) and repeats it after (h); encoding follows EN (single subtraction after (h))" = true ∧
    x.premise "Drafting note (EN & FR, para (h)): 'the year' and 'the particular taxation year' have no explicit antecedent in a 'particular time' definition and para (h) carries no 'in the period' limit" = true ∧
    x.defeats "257" = false ∧
    x.defeats "52(3)" = false ∧
    x.candidate "In this Subdivision, 'capital dividend account' of a corporation at any particular time means the amount, if any, by which the total of: (a) net non-taxable portion of capital gains (computed without reference to subclause 52(3)(a)(ii)(A)(II) and subparagraph 53(1)(b)(ii)) plus (i.1) post-September 15, 2016 trust capital gain distributions over (ii) non-allowable capital losses; (b) s. 83(2) capital dividends received; (c)-(c.2) pre-2000, 2000, and post-Oct 17, 2000 eligible capital property / s. 14(1)(b) (as it read before 2017) & s. 13(38)(d)(iii) amounts; (d) net life insurance proceeds on death; (e) pre-May 24, 1985 life insurance CDA; (f) pre-September 16, 2016 trust capital gain distributions (excluding s. 104(21.4) as it read for last year beginning before Nov 2011); (g) trust capital dividend distributions; and (h) if a CCPC throughout the year or a substantive CCPC at any time in the year, (i) s. 113(1)(a.1) deductions less sub-subclause 113(1)(a.1)(ii)(A)(II)1 and (ii) ss. 113(1)(b)-(c) 'low RTF amount' deductions (absent s. 93.4(3) election, or under s. 93.4(3)(c)) less clause 113(1)(c)(i)(A) exceeds all capital dividends that became payable after the commencement of the period and before the particular time." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_89_1_CDA, and_assoc]

end rule_DIV_89_1_CDA

namespace rule_DIV_89_1_DESIG_PROP

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_89_1_DESIG_PROP x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In this Subdivision, 'designated property' means (a) property of a private corporation that last became a private corporation before November 13, 1981 acquired before that date (or after Nov 12, 1981 under a written agreement entered on or before Nov 12, 1981), (b) property acquired by a private corporation from another private corporation with which it was not dealing at arm's length (otherwise than by virtue of a right referred to in paragraph 251(5)(b)) at the time the property was acquired, where it was designated property of the other private corporation, (c) a share acquired on a s. 51, 85(1), 85.1, 86 or 87 rollover in exchange for another share that was designated property, or (d) a s. 44 replacement property for designated property disposed of by virtue of an event in paragraph (b), (c) or (d) of 'proceeds of disposition' in s. 54." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_89_1_DESIG_PROP, and_assoc]

end rule_DIV_89_1_DESIG_PROP

namespace rule_DIV_89_1_ELIG_DIV

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_89_1_ELIG_DIV x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In this Subdivision (and Act-wide via s. 248(1)), 'eligible dividend' means (a) the portion of a taxable dividend received by a person resident in Canada, paid by a corporation resident in Canada, and designated under subsection 89(14) to be an eligible dividend, and (b) in respect of a person resident in Canada, an amount deemed by subsection 96(1.11) or 104(16) to be a taxable dividend received by the person." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_89_1_ELIG_DIV, and_assoc]

end rule_DIV_89_1_ELIG_DIV

namespace rule_DIV_89_1_EEDD_A

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_89_1_EEDD_A.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_89_1_EEDD_A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "paragraph (c) anti-avoidance does not apply" = true ∧
    x.premise "corporation is a CCPC or deposit insurance corporation in the year" = true ∧
    x.premise "eligDivYearShare = C / A (proportion of this eligible dividend to total eligible dividends paid in the year; 0 when A = 0)" = true ∧
    x.defeats "89(1)" = false ∧
    x.candidate "In this Subdivision (and Act-wide via s. 248(1)), 'excessive eligible dividend designation' (paragraph (a), CCPC or deposit insurance corporation): unless paragraph (c) applies, the amount, if any, determined by the formula (A - B) × C/A, where A is total eligible dividends paid in the year, B is max(0, GRIP at year-end), and C is the eligible dividend." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_89_1_EEDD_A, and_assoc]

end rule_DIV_89_1_EEDD_A

namespace rule_DIV_89_1_EEDD_B

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_89_1_EEDD_B.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_89_1_EEDD_B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "paragraph (c) anti-avoidance does not apply" = true ∧
    x.premise "corporation is neither a CCPC nor a deposit insurance corporation in the year" = true ∧
    x.premise "eligDivTimeShare = B / C (proportion of this eligible dividend to total eligible dividends paid at that time; 0 when C = 0)" = true ∧
    x.defeats "89(1)" = false ∧
    x.candidate "In this Subdivision (and Act-wide via s. 248(1)), 'excessive eligible dividend designation' (paragraph (b), non-CCPC / non-DIC): unless paragraph (c) applies, the amount, if any, determined by the formula A × B/C, where A is the lesser of total eligible dividends paid at that time and LRIP at that time, B is the eligible dividend, and C is total eligible dividends paid at that time." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_89_1_EEDD_B, and_assoc]

end rule_DIV_89_1_EEDD_B

namespace rule_DIV_89_1_EEDD_C

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_89_1_EEDD_C.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_89_1_EEDD_C x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "applies if it is reasonable to consider that the eligible dividend was paid in a transaction, or as part of a series of transactions, one of the main purposes of which was to artificially maintain or increase the corporation's GRIP or to artificially maintain or decrease the corporation's LRIP" = true ∧
    x.premise "when satisfied, fixes the excessive eligible dividend designation at the full amount of the eligible dividend regardless of the corporation's GRIP or LRIP balance (paragraphs (a) and (b) yield via 'unless paragraph (c) applies to the dividend')" = true ∧
    x.candidate "In this Subdivision (and Act-wide via s. 248(1)), 'excessive eligible dividend designation' (paragraph (c), anti-avoidance): an amount equal to the amount of the eligible dividend, if it is reasonable to consider that the eligible dividend was paid in a transaction, or as part of a series of transactions, one of the main purposes of which was to artificially maintain or increase the corporation's general rate income pool (GRIP) or to artificially maintain or decrease the corporation's low rate income pool (LRIP)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_89_1_EEDD_C, and_assoc]

end rule_DIV_89_1_EEDD_C

namespace rule_DIV_89_1_GRF

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_89_1_GRF x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In this Subdivision, 'general rate factor' of a corporation for a taxation year is the day-weighted sum of 0.68 (days before 2010), 0.69 (days in 2010), 0.70 (days in 2011), and 0.72 (days after 2011)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_89_1_GRF, and_assoc]

end rule_DIV_89_1_GRF

namespace rule_DIV_89_1_GRIP

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_89_1_GRIP.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_89_1_GRIP x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "corporation is a taxable Canadian corporation that is a CCPC or deposit insurance corporation in the year" = true ∧
    x.premise "explicitly 'positive or negative amount' in both EN and FR ('somme positive ou négative'), so bare sub is used (not floored at nil by s. 257)" = true ∧
    x.premise "D = generalRateFactor × adjustedTaxableIncome (0.72 for taxation years after 2011); G(b) sets G = 0 when s. 89(4) applies (set prevEligDivsPaid = 0 in that case)" = true ∧
    x.premise "E aggregates para (a) eligible dividends received and para (b) foreign affiliate net deductions (subpara (i)(A)-(B) for CCPCs; subpara (ii)(A)-(C) for deposit insurance corporations)" = true ∧
    x.defeats "248(1)" = false ∧
    x.defeats "123.4(1)" = false ∧
    x.candidate "In this Subdivision (and Act-wide via s. 248(1)), 'general rate income pool' at the end of a particular taxation year of a taxable Canadian corporation that is a CCPC or deposit insurance corporation is the positive or negative amount A - B (explicitly permitting negative values, displacing s. 257), where A (determined before taking into consideration specified future tax consequences for the particular year) is the positive or negative amount C + D + E + F - G (preceding GRIP + general rate factor × adjusted taxable income + E [eligible dividends received plus foreign affiliate s. 113(1)(a)/(a.1)/(b)/(c) net additions split across CCPC vs deposit insurance corporation sub-limbs] + ss. 89(4)-(6) additions - G [net prior-year eligible dividends paid, or nil if s. 89(4) applies]) and B = H × (I - J) (general rate factor × reduction in preceding 3 years' full rate taxable income, read without s. 123.4(1)(a)(i)-(iii), caused by specified future tax consequences)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_89_1_GRIP, and_assoc]

end rule_DIV_89_1_GRIP

namespace rule_DIV_89_1_LRIP

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_89_1_LRIP.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_89_1_LRIP x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "corporation is resident in Canada and is neither a CCPC nor a deposit insurance corporation in the year" = true ∧
    x.premise "floored at nil by s. 257 (no 'positive or negative' wording in EN or FR)" = true ∧
    x.premise "lripAiiBaseD = prior-year AII if substantive CCPC at any time in preceding year or would (but for para (d) of CCPC in s. 125(7)) be CCPC in preceding year, else 0" = true ∧
    x.premise "lripSbdBaseE = prior-year grossed-up s. 125(1) SBD if not CCPC in preceding year, else 0" = true ∧
    x.premise "lripInvCorpDedBaseF = prior-year s. 130(1) deduction if investment corporation in preceding year, else 0" = true ∧
    x.defeats "125(7)" = false ∧
    x.candidate "In this Subdivision (and Act-wide via s. 248(1)), 'low rate income pool' at any particular time in a particular taxation year of a corporation resident in Canada that is neither a CCPC nor a deposit insurance corporation is the amount determined by (A + B + C + D + E + F) - (G + H) (floored at nil by s. 257): prior-year LRIP (A) + s. 112 non-eligible dividends that became payable in the year before the particular time (B) + ss. 89(8)-(10) additions (C) + 80% of prior-year AII if substantive CCPC at any time in or (but for s. 125(7)(d)) CCPC in preceding year (D) + 80% of prior-year grossed-up SBD if not CCPC in preceding year (E) + 4× prior-year s. 130(1) deduction if investment corporation (F), less (G) non-eligible taxable dividends (excluding ss. 130.1(4)/131(1) capital gains dividends and s. 130.1(1) deductible dividends) that became payable (a) in the year before the particular time or (b) in the preceding year up to min(D, portion that did not reduce prior-year LRIP) and (H) prior EEDDs in the year before the particular time." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_89_1_LRIP, and_assoc]

end rule_DIV_89_1_LRIP

namespace rule_DIV_89_1_PUC

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_89_1_PUC x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "89(1)" = false ∧
    x.candidate "In this Subdivision (and Act-wide via s. 248(1)), 'paid-up capital' at any particular time means: (a) per share, class PUC divided by issued and outstanding shares of the class; (b) per class, (i) before May 7, 1974 corporate-law PUC without reference to the Act, (ii) May 7, 1974 to March 31, 1977 computed under the 1952 Act as of March 31, 1977, and (iii) after March 31, 1977 corporate-law PUC without reference to the Act except ss. 51(3), 66.3(2), 66.3(4), 84.1, 84.2, 85(2.1), 85.1(2.1), 85.1(8), 86(2.1), 87(3), 87(9), 128.1(1)(c.3), 128.1(2), 128.1(3), 135.2, 138(11.7), 139.1(6), 139.1(7), 148(7), 192(4.1), 194(4.1), 212.1 and 212.3 (with a deeming rule for cooperatives under s. 136(2) and credit unions lacking statutory PUC equal to the amount, if any, by which amounts received exceed repayments); and (c) for all shares, the sum of all class PUCs." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_89_1_PUC, and_assoc]

end rule_DIV_89_1_PUC

namespace rule_DIV_89_1_PRIV_CORP

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_89_1_PRIV_CORP x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In this Subdivision (and Act-wide via s. 248(1)), 'private corporation' at any particular time means a corporation resident in Canada that is not a public corporation and is not controlled by one or more public corporations (other than prescribed venture capital corporations) or prescribed federal Crown corporations or any combination thereof; with deeming rules (a)-(b) fixing when a corporation continuously private since 1972 or incorporation last became a private corporation." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_89_1_PRIV_CORP, and_assoc]

end rule_DIV_89_1_PRIV_CORP

namespace rule_DIV_89_1_PUB_CORP

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_89_1_PUB_CORP x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In this Subdivision (and Act-wide via s. 248(1)), 'public corporation' at any particular time means a corporation resident in Canada: (a) with a class of shares listed on a designated stock exchange in Canada; (b) other than a prescribed labour-sponsored venture capital corporation, that after June 18, 1971 elected before the particular time or was designated in writing by the Minister before the day that is 30 days before the day including the particular time while complying with prescribed shareholder/dispersal/trading conditions (and has not ceased under (c)); or (c) other than a prescribed LSVCC, that was previously a public corporation after June 18, 1971 unless it elected before the particular time or was designated by the Minister before the day 30 days prior not to be one; with an election to deem public status from the start of the first taxation year." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_89_1_PUB_CORP, and_assoc]

end rule_DIV_89_1_PUB_CORP

namespace rule_DIV_89_1_TCC

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_89_1_TCC x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In this Subdivision (and Act-wide via s. 248(1)), 'taxable Canadian corporation' means a corporation that, at the relevant time, (a) was a Canadian corporation, and (b) was not, by reason of a statutory provision, exempt from tax under Part I." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_89_1_TCC, and_assoc]

end rule_DIV_89_1_TCC

namespace rule_DIV_89_1_TAXABLE_DIV

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_89_1_TAXABLE_DIV x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In this Subdivision (and Act-wide via s. 248(1)), 'taxable dividend' means a dividend other than (a) a dividend for which the paying corporation elected under pre-1979 subsection 83(1) or under subsection 83(2), and (b) a qualifying dividend paid by a public corporation on a prescribed class of tax-deferred preferred shares within subsection 83(1)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_89_1_TAXABLE_DIV, and_assoc]

end rule_DIV_89_1_TAXABLE_DIV

namespace rule_DIV_89_1_01

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_89_1_01 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "The definitions in subsection 138(12) apply to section 89." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_89_1_01, and_assoc]

end rule_DIV_89_1_01

namespace rule_DIV_89_1_1

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_89_1_1.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_89_1_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "corporation becoming a CCPC" = true ∧
    x.premise "particular time is after March 31, 1977" = true ∧
    x.premise "corporation was, at a previous time, a private corporation controlled directly or indirectly in any manner whatever by one or more non-resident persons" = true ∧
    x.premise "corporation becomes a Canadian-controlled private corporation at the particular time" = true ∧
    x.premise "carve-out: does not apply where the corporation becomes a CCPC by reason of a change in the residence of one or more of its shareholders" = true ∧
    x.defeats "89(1)" = false ∧
    x.performed "Where after March 31, 1977 a corporation that was previously a private corporation controlled directly or indirectly in any manner whatever by one or more non-resident persons becomes a CCPC (other than by a change in shareholder residence), its capital dividend account immediately before that time shall be deducted in computing its capital dividend account at and after that time." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_89_1_1, and_assoc]

end rule_DIV_89_1_1

namespace rule_DIV_89_1_2

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_89_1_2.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_89_1_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "corporation ceasing to be Part I tax-exempt" = true ∧
    x.premise "particular time is after November 26, 1987" = true ∧
    x.premise "corporation ceases at the particular time to be exempt from tax under Part I on its taxable income" = true ∧
    x.defeats "89(1)" = false ∧
    x.performed "Where after November 26, 1987 a corporation ceases to be exempt from tax under Part I on its taxable income, its capital dividend account (computed without reference to s. 89(1.2)) immediately after that time shall be deducted in computing its capital dividend account at and after that time." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_89_1_2, and_assoc]

end rule_DIV_89_1_2

namespace rule_DIV_89_2A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_89_2A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For section 89, a corporation that was a beneficiary under a life insurance policy on June 28, 1982 is deemed not to have been a beneficiary on or before June 28, 1982 if after December 1, 1982 a prescribed premium was paid or there was a prescribed increase in any death benefit under the policy." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_89_2A, and_assoc]

end rule_DIV_89_2A

namespace rule_DIV_89_2B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_89_2B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For section 89, a corporation that becomes a beneficiary under a life insurance policy by virtue of an amalgamation or winding-up to which subsection 87(1) or 88(1) applies is deemed to have been a beneficiary throughout the period during which its predecessor or subsidiary was a beneficiary." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_89_2B, and_assoc]

end rule_DIV_89_2B

namespace rule_DIV_89_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_89_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "corporation or Minister" = true ∧
    x.candidate "Where a dividend becomes payable at the same time on more than one class of shares, for sections 83, 84 and 88 the dividends are deemed to become payable at different times in the order designated (a) by the corporation on or before its return filing-due date for that year, or (b) in any other case, by the Minister." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_89_3, and_assoc]

end rule_DIV_89_3

namespace rule_DIV_89_4

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_89_4.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_89_4 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "corporation becoming a CCPC or deposit insurance corporation" = true ∧
    x.premise "no 'positive or negative' clause, so s. 257 floors A + B + C - D - E - F - G - H at nil; C is itself floored ('the amount, if any, by which')" = true ∧
    x.invoked "If a corporation is a CCPC or deposit insurance corporation in a particular taxation year after being a non-CCPC/non-DIC resident corporation in the preceding year, there may be included in computing its GRIP at the end of the particular year the formula amount A + B + C - D - E - F - G - H (floored at nil by s. 257): (A) cost amount of property, (B) money on hand, (C) excess of hypothetical unlimited-income s. 111(1) losses over actual s. 111(1) losses deducted in the preceding year, less (D) debts and obligations, (E) paid-up capital of all issued and outstanding shares, (F) reserves deducted in the preceding year, (G) capital dividend account immediately before preceding year-end, and (H) low rate income pool immediately before preceding year-end." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_89_4, and_assoc]

end rule_DIV_89_4

namespace rule_DIV_89_5A

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_89_5A.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_89_5A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "new corporation after amalgamation" = true ∧
    x.premise "explicitly 'the positive or negative amount determined ... by the formula A - B' (bare sub); B is 'the amount, if any, by which' (excess)" = true ∧
    x.performed "If a CCPC or deposit insurance corporation is formed by a s. 87(1) amalgamation, there shall be included in its GRIP at the end of its first taxation year, for each predecessor that was a CCPC or DIC in its last taxation year, the positive or negative amount A - B (bare sub, displacing s. 257), where A is the predecessor's GRIP at the end of its last year and B is the excess of eligible dividends paid over EEDDs in that last year." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_89_5A, and_assoc]

end rule_DIV_89_5A

namespace rule_DIV_89_5B

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_89_5B.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_89_5B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "new corporation after amalgamation" = true ∧
    x.premise "no 'resident in Canada' condition on the non-CCPC predecessor in s. 89(5)(b)" = true ∧
    x.premise "floored at nil by s. 257 (no 'positive or negative' clause)" = true ∧
    x.performed "For each non-CCPC/non-DIC predecessor in a s. 87(1) amalgamation forming a CCPC or deposit insurance corporation, there shall be included in the new corporation's first-year-end GRIP the formula amount A + B + C - D - E - F - G - H (floored at nil by s. 257: cost amount + money + excess undeducted s. 111(1) losses, less debts, PUC, reserves, CDA, and LRIP of the non-CCPC predecessor)." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_89_5B, and_assoc]

end rule_DIV_89_5B

namespace rule_DIV_89_6A

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_89_6A.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_89_6A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "parent corporation after s. 88(1) winding-up" = true ∧
    x.premise "explicitly 'the positive or negative amount determined by the formula A - B' (bare sub); B is floored excess" = true ∧
    x.performed "If s. 88(1) applies to the winding-up of a CCPC or deposit insurance corporation subsidiary into a CCPC or DIC parent, there shall be included in the parent's GRIP at the end of the taxation year immediately following the year it receives the subsidiary's assets the positive or negative amount A - B (bare sub: subsidiary GRIP at end of its last year minus excess of eligible dividends paid over EEDDs in that last year)." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_89_6A, and_assoc]

end rule_DIV_89_6A

namespace rule_DIV_89_6B

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_89_6B.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_89_6B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "parent corporation after s. 88(1) winding-up" = true ∧
    x.premise "floored at nil by s. 257 (no 'positive or negative' clause)" = true ∧
    x.performed "If s. 88(1) applies to the winding-up of a non-CCPC/non-DIC subsidiary into a CCPC or deposit insurance corporation parent, there shall be included in the parent's GRIP at the end of the following taxation year the formula amount A + B + C - D - E - F - G - H (floored at nil by s. 257: subsidiary cost amount + money + excess undeducted s. 111(1) losses, less debts, PUC, reserves, CDA, and LRIP)." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_89_6B, and_assoc]

end rule_DIV_89_6B

namespace rule_DIV_89_7

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_89_7 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "89(11)" = false ∧
    x.defeats "123.4(1)" = false ∧
    x.defeats "89(7)" = false ∧
    x.candidate "Transitional 2006 GRIP: if a corporation was (or, but for a s. 89(11) election, would have been) a CCPC throughout its first taxation year including any part of January 1, 2006, its GRIP at the end of its immediately preceding taxation year is deemed to be max(0, A - B), where A is the total of: (a) 63% of full rate taxable income (s. 123.4(1), before SFTC) for taxation years ended after 2000 and before 2004, (b) 63% of full rate taxable income (read without subparagraphs 123.4(1)(a)(i) and (ii), before SFTC) for taxation years ended after 2003 and before 2006, and (c) amounts deductible under s. 112(1) for years ended after 2000 and before 2006 on dividends from a connected payer corporation (s. 186(4)) reasonably attributable to amounts described (or that would be described if s. 89(7) applied to the payer) in paras (a)-(c) of the payer; and B is all taxable dividends paid in those years." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_89_7, and_assoc]

end rule_DIV_89_7

namespace rule_DIV_89_8

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_89_8.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_89_8 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "corporation ceasing to be a CCPC or deposit insurance corporation" = true ∧
    x.premise "cdaPriorG = preceding-year-end CDA ONLY if corporation is not a private corporation in the particular year, else 0" = true ∧
    x.premise "H = I - J is explicitly 'the positive or negative amount' (bare sub), while outer A+B+C-D-E-F-G-H is floored at nil by s. 257" = true ∧
    x.performed "If a corporation is neither a CCPC nor a deposit insurance corporation in a particular taxation year after being a CCPC or DIC in its preceding year, there shall be included in computing its LRIP at any time in the particular year the formula amount A + B + C - D - E - F - G - H (floored at nil by s. 257): cost amount (A) + money (B) + excess undeducted s. 111(1) losses (C), less debts/obligations (D), PUC (E), reserves deducted in preceding year (F), G = prior CDA ONLY if not a private corporation in the particular year (else nil), and H = the positive or negative amount I - J (bare sub: preceding GRIP minus excess of preceding eligible dividends paid over preceding EEDDs)." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_89_8, and_assoc]

end rule_DIV_89_8

namespace rule_DIV_89_9A

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_89_9A.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_89_9A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "non-CCPC new corporation after amalgamation" = true ∧
    x.premise "new corporation is resident in Canada and is neither a Canadian-controlled private corporation nor a deposit insurance corporation" = true ∧
    x.premise "new corporation is formed as a result of the amalgamation or merger of two or more corporations, one or more of which is a taxable Canadian corporation" = true ∧
    x.premise "predecessor corporation was, in its taxation year that ended immediately before the amalgamation, neither a Canadian-controlled private corporation nor a deposit insurance corporation" = true ∧
    x.performed "If a resident corporation that is neither a CCPC nor a deposit insurance corporation is formed by an amalgamation or merger involving at least one taxable Canadian corporation, there shall be included in its LRIP at any time in its first taxation year, for each predecessor that was neither a CCPC nor a DIC in its last taxation year, that predecessor's LRIP at the end of that year." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_89_9A, and_assoc]

end rule_DIV_89_9A

namespace rule_DIV_89_9B

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_89_9B.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_89_9B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "non-CCPC new corporation after amalgamation" = true ∧
    x.premise "requires CCPC predecessor to have been a CCPC or DIC THROUGHOUT ('tout au long') its last taxation year" = true ∧
    x.premise "cdaPriorG = predecessor CDA ONLY if new corporation is not a private corporation in its first year, else 0" = true ∧
    x.premise "H = I - J is explicitly 'the positive or negative amount' (bare sub); outer formula floored at nil by s. 257" = true ∧
    x.performed "If a resident corporation that is neither a CCPC nor a deposit insurance corporation is formed by an amalgamation or merger of two or more corporations one or more of which is a taxable Canadian corporation, for each predecessor that was a CCPC or deposit insurance corporation throughout its last taxation year before the amalgamation, there shall be included in the new corporation's LRIP at any time in its first taxation year the formula amount A + B + C - D - E - F - G - H (floored at nil by s. 257), where G is the predecessor's CDA ONLY if the new corporation is not a private corporation in its first year (else nil) and H is the positive or negative amount I - J (bare sub: predecessor GRIP minus net eligible dividends paid)." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_89_9B, and_assoc]

end rule_DIV_89_9B

namespace rule_DIV_89_10A

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_89_10A.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_89_10A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "non-CCPC parent after winding-up" = true ∧
    x.premise "in a particular taxation year, parent corporation is neither a Canadian-controlled private corporation nor a deposit insurance corporation" = true ∧
    x.premise "in the particular taxation year, all or substantially all of the subsidiary's assets were distributed to the parent on a dissolution or winding-up of the subsidiary" = true ∧
    x.premise "subsidiary was, in its last taxation year (during which its assets were distributed on the winding-up), neither a Canadian-controlled private corporation nor a deposit insurance corporation" = true ∧
    x.performed "If in a particular taxation year a non-CCPC/non-DIC parent receives all or substantially all of a subsidiary's assets distributed on a dissolution or winding-up in the particular taxation year, and the subsidiary was neither a CCPC nor a DIC in its last taxation year, there shall be included in the parent's LRIP at any time in the particular taxation year at or after the end of the subsidiary's last year the subsidiary's LRIP immediately before the end of that taxation year." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_89_10A, and_assoc]

end rule_DIV_89_10A

namespace rule_DIV_89_10B

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_89_10B.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_89_10B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "non-CCPC parent after winding-up" = true ∧
    x.premise "cdaPriorG = subsidiary CDA ONLY if parent is not a private corporation in the particular year, else 0" = true ∧
    x.premise "H = I - J is explicitly 'the positive or negative amount' (bare sub); outer formula floored at nil by s. 257" = true ∧
    x.performed "If in a particular taxation year all or substantially all of the assets of a subsidiary were distributed to a non-CCPC/non-DIC parent on a dissolution or winding-up and the subsidiary was a CCPC or DIC in its last taxation year, there shall be included in the parent's LRIP at any time in the particular taxation year at or after the end of the subsidiary's last year the formula amount A + B + C - D - E - F - G - H (floored at nil by s. 257), where G is the subsidiary's CDA ONLY if the parent is not a private corporation in the particular year (else nil) and H is the positive or negative amount I - J (bare sub: subsidiary GRIP minus net eligible dividends paid)." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_89_10B, and_assoc]

end rule_DIV_89_10B

namespace rule_DIV_89_11

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_89_11.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_89_11 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "corporation" = true ∧
    x.premise "corporation files with the Minister an election in prescribed form to have subsection 89(11) apply" = true ∧
    x.premise "election is filed on or before the corporation's filing-due date for the particular taxation year" = true ∧
    x.premise "subject to subsection 89(12) (revocation) and subsection 89(13) (consent required for subsequent election after revocation)" = true ∧
    x.defeats "89(12)" = false ∧
    x.invoked "Subject to subsection 89(12), a corporation that files an election in prescribed form with the Minister on or before its filing-due date for a particular taxation year is deemed, for the purposes described in paragraph (d) of the definition 'Canadian-controlled private corporation' in subsection 125(7), not to be a CCPC at any time in or after that taxation year." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_89_11, and_assoc]

end rule_DIV_89_11

namespace rule_DIV_89_12

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_89_12.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_89_12 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "corporation" = true ∧
    x.premise "corporation has an election described in subsection 89(11)" = true ∧
    x.premise "corporation files with the Minister, on or before its filing-due date for a particular taxation year, a notice in prescribed form revoking the election as of the end of the particular taxation year" = true ∧
    x.defeats "89(11)" = false ∧
    x.invoked "If a corporation files with the Minister on or before its filing-due date for a particular taxation year a notice in prescribed form revoking a s. 89(11) election as of the end of that year, the election ceases to apply at the end of that particular taxation year." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_89_12, and_assoc]

end rule_DIV_89_12

namespace rule_DIV_89_13

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_89_13.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_89_13 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "Minister and corporation" = true ∧
    x.premise "corporation has previously revoked an election under subsection 89(12)" = true ∧
    x.premise "subsequent election under subsection 89(11) or subsequent revocation under subsection 89(12) is invalid unless (a) the Minister consents in writing to the subsequent election or subsequent revocation, and (b) the corporation complies with any conditions imposed by the Minister" = true ∧
    x.defeats "89(11)" = false ∧
    x.defeats "89(12)" = false ∧
    x.candidate "If a corporation has revoked an election under subsection 89(12), any subsequent election under subsection 89(11) or subsequent revocation under subsection 89(12) is invalid unless (a) the Minister consents in writing and (b) the corporation complies with any conditions imposed by the Minister." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_89_13, and_assoc]

end rule_DIV_89_13

namespace rule_DIV_89_14

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_89_14.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_89_14 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "corporation" = true ∧
    x.premise "corporation pays a dividend at a particular time" = true ∧
    x.premise "corporation notifies in writing at that time each person or partnership to whom the dividend is paid that the portion of the dividend is an eligible dividend" = true ∧
    x.invoked "A corporation designates a portion of a dividend it pays at any time to be an eligible dividend by notifying in writing at that time each person or partnership to whom the dividend is paid that the portion of the dividend is an eligible dividend." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_89_14, and_assoc]

end rule_DIV_89_14

namespace rule_DIV_89_14_1

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_89_14_1.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_89_14_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "Minister" = true ∧
    x.premise "in the opinion of the Minister, the circumstances are such that it would be just and equitable to permit the subsection 89(14) designation" = true ∧
    x.premise "designation is made before the day that is three years after the day on which the designation was required to be made" = true ∧
    x.invoked "If in the Minister's opinion it would be just and equitable to permit a s. 89(14) eligible dividend designation to be made before the day that is three years after the day on which the designation was required to be made, the designation is deemed to have been made at the time it was required to be made." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_89_14_1, and_assoc]

end rule_DIV_89_14_1

namespace rule_DIV_89_14_2

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_89_14_2.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_89_14_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "Minister" = true ∧
    x.premise "consequence of the application of subparagraph (a)(iii) of the definition 'eligible refundable dividend tax on hand' in subsection 129(4)" = true ∧
    x.premise "in the opinion of the Minister, the circumstances are such that it would be just and equitable to permit the subsection 89(14) designation" = true ∧
    x.premise "designation is made before the day that is six years after the day on which the designation was required to be made" = true ∧
    x.invoked "If, as a consequence of subparagraph (a)(iii) of the definition 'eligible refundable dividend tax on hand' in subsection 129(4), in the Minister's opinion it would be just and equitable to permit a s. 89(14) designation before the day that is six years after the required day, the designation is deemed to have been made at the required time." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_89_14_2, and_assoc]

end rule_DIV_89_14_2

namespace rule_DIV_89_15

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_89_15 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "137.1(5)" = false ∧
    x.defeats "137.1(5.1)" = false ∧
    x.candidate "For paragraphs 87(2)(vv) and (ww) (including, for greater certainty, as provided under paragraph 88(1)(e.2)), the definitions EEDD, GRIP and LRIP in s. 89(1), and ss. 89(4)-(6) and (8)-(10), a corporation is a 'deposit insurance corporation' if it would be one under s. 137.1(5) read without reference to paragraph (b) and if this Act were read without reference to subsection 137.1(5.1)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_89_15, and_assoc]

end rule_DIV_89_15

namespace rule_DIV_82_1A

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_82_1A.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_82_1A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "taxpayer" = true ∧
    x.premise "nonEligSlaDeemedPaid = 0 unless taxpayer is an individual with s. 260(5.1) securities lending arrangement dividend compensation payments" = true ∧
    x.premise "excludes eligible dividends (captured in 82(1)(a.1)) and amounts described in paras (c), (d) or (e)" = true ∧
    x.performed "In computing income for a taxation year, a taxpayer shall include the amount, if any, by which (i) all taxable dividends (other than eligible dividends and amounts in paras (c), (d) or (e)) received in the year from corporations resident in Canada exceeds (ii) if an individual, amounts paid or deemed under s. 260(12)(b) paid in the year and deemed under s. 260(5.1) received by another person as a non-eligible taxable dividend." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_82_1A, and_assoc]

end rule_DIV_82_1A

namespace rule_DIV_82_1A1

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_82_1A1.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_82_1A1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "taxpayer" = true ∧
    x.premise "eligSlaDeemedPaid = 0 unless taxpayer is an individual with s. 260(5.1) SLA eligible dividend payments" = true ∧
    x.premise "excludes amounts included under paras (c), (d) or (e)" = true ∧
    x.performed "In computing income for a taxation year, a taxpayer shall include the amount, if any, by which (i) all eligible dividends (other than amounts included because of paras (c), (d) or (e)) received in the year from corporations resident in Canada exceeds (ii) if an individual, amounts paid or deemed under s. 260(12)(b) paid in the year and deemed under s. 260(5.1) received by another person as an eligible dividend." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_82_1A1, and_assoc]

end rule_DIV_82_1A1

namespace rule_DIV_82_1B_I

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_82_1B_I.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_82_1B_I x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "individual (other than a trust that is a registered charity)" = true ∧
    x.premise "taxpayer is an individual other than a trust that is a registered charity" = true ∧
    x.premise "formula encodes clause 82(1)(b)(i)(B) ('for taxation years after 2018', 15%); clause (A) ('for the 2018 taxation year', 16%) is recorded in amounts and applies only to the 2018 taxation year" = true ∧
    x.performed "If the taxpayer is an individual other than a trust that is a registered charity, the taxpayer shall include the non-eligible dividend gross-up equal to the paragraph 82(1)(a) amount multiplied by 15% for taxation years after 2018 (clause (B); formula operative for post-2018 years) or 16% for the 2018 taxation year (clause (A))." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_82_1B_I, and_assoc]

end rule_DIV_82_1B_I

namespace rule_DIV_82_1B_II

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_82_1B_II.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_82_1B_II x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "individual (other than a trust that is a registered charity)" = true ∧
    x.premise "taxpayer is an individual other than a trust that is a registered charity" = true ∧
    x.premise "formula encodes clause 82(1)(b)(ii)(D) ('for taxation years that end after 2011', 38%); historical rates in clauses (A) ('end after 2005 and before 2010', 45%), (B) (2010, 44%), and (C) (2011, 41%) are recorded in amounts" = true ∧
    x.performed "If the taxpayer is an individual other than a trust that is a registered charity, the taxpayer shall include the eligible dividend gross-up equal to the paragraph 82(1)(a.1) amount multiplied by 38% for taxation years that end after 2011 (clause (D); formula operative for years ending after 2011), or 45% (years ending after 2005 and before 2010), 44% (2010), 41% (2011)." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_82_1B_II, and_assoc]

end rule_DIV_82_1B_II

namespace rule_DIV_82_1C

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_82_1C.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_82_1C x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "taxpayer" = true ∧
    x.premise "taxpayer receives a taxable dividend in the taxation year from a corporation resident in Canada" = true ∧
    x.premise "dividend is received under a dividend rental arrangement of the taxpayer" = true ∧
    x.premise "subject to subsection 82(1.1) (share acquired before receipt time and after April 1989)" = true ∧
    x.performed "In computing income for a taxation year, a taxpayer shall include (without gross-up) all taxable dividends received in the year from corporations resident in Canada under dividend rental arrangements of the taxpayer." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_82_1C, and_assoc]

end rule_DIV_82_1C

namespace rule_DIV_82_1D

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_82_1D.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_82_1D x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "taxpayer" = true ∧
    x.premise "taxpayer receives a taxable dividend in the taxation year from a corporation resident in Canada that is not a taxable Canadian corporation" = true ∧
    x.premise "carve-out: excludes taxable dividends described in paragraph 82(1)(c)" = true ∧
    x.performed "In computing income for a taxation year, a taxpayer shall include (without gross-up) all taxable dividends (other than those in paragraph (c)) received in the year from corporations resident in Canada that are not taxable Canadian corporations." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_82_1D, and_assoc]

end rule_DIV_82_1D

namespace rule_DIV_82_1E

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_82_1E.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_82_1E x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "trust" = true ∧
    x.premise "taxpayer is a trust" = true ∧
    x.premise "taxable dividend (other than a taxable dividend described in paragraph 82(1)(c) or (d)) was received by the trust in the taxation year on a share of the capital stock of a taxable Canadian corporation" = true ∧
    x.premise "all or part of the dividend can reasonably be considered to have been included in computing the income of a beneficiary under the trust who was non-resident at the end of the taxation year" = true ∧
    x.performed "If the taxpayer is a trust, it shall include (without gross-up) all or part of any taxable dividend (other than in paras (c) or (d)) received in the year on a share of a taxable Canadian corporation that can reasonably be considered included in computing the income of a beneficiary who was non-resident at the end of the taxation year." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_82_1E, and_assoc]

end rule_DIV_82_1E

namespace rule_DIV_82_1_1

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_82_1_1.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_82_1_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "taxable dividend received at any time as part of a dividend rental arrangement" = true ∧
    x.premise "share on which the dividend was received was acquired before that time and after April, 1989" = true ∧
    x.defeats "82(1)(c)" = false ∧
    x.candidate "An amount is included in paragraph 82(1)(c) in respect of a taxable dividend received at any time as part of a dividend rental arrangement only if the dividend was received on a share acquired before that time and after April, 1989." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_82_1_1, and_assoc]

end rule_DIV_82_1_1

namespace rule_DIV_82_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_82_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Where by reason of subsection 56(4) or 56(4.1) or sections 74.1 to 75 (or s. 74 of the 1952 Act) a dividend received by another person is included in computing a taxpayer's income, the dividend is deemed for the purposes of this Act to have been received by the taxpayer." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_82_2, and_assoc]

end rule_DIV_82_2

namespace rule_DIV_82_3

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_82_3.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_82_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "taxpayer with spouse or common-law partner" = true ∧
    x.premise "Drafting note (EN vs FR): EN contains a stray 'that is less than'; FR is grammatically clean" = true ∧
    x.defeats "118(1)(a)" = false ∧
    x.invoked "Where the taxpayer's spousal credit under paragraph 118(1)(a) would, but for this subsection, be less than if no s. 82(1) dividend were included in the spouse's or common-law partner's income, and the taxpayer so elects in the Part I return, all paragraph 82(1)(a) and (a.1) dividends received in the year from taxable Canadian corporations by the spouse or common-law partner are deemed received by the taxpayer and not by the spouse or common-law partner." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_82_3, and_assoc]

end rule_DIV_82_3

namespace rule_DIV_121_A

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_121_A.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_121_A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "individual" = true ∧
    x.premise "taxpayer is an individual with a subparagraph 82(1)(b)(i) non-eligible gross-up inclusion" = true ∧
    x.premise "formula encodes subparagraph 121(a)(ii) ('for taxation years after 2018', 9/13); subparagraph (i) ('for the 2018 taxation year', 8/11) is recorded in amounts" = true ∧
    x.invoked "An individual may deduct from Part I tax otherwise payable the non-eligible dividend tax credit equal to the subparagraph 82(1)(b)(i) gross-up multiplied by 9/13 for taxation years after 2018 (subpara (ii); formula operative for post-2018 years) or 8/11 for the 2018 taxation year (subpara (i))." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_121_A, and_assoc]

end rule_DIV_121_A

namespace rule_DIV_121_B

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_121_B.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_121_B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "individual" = true ∧
    x.premise "taxpayer is an individual with a subparagraph 82(1)(b)(ii) eligible gross-up inclusion" = true ∧
    x.premise "formula encodes subparagraph 121(b)(iv) ('for taxation years after 2011', 6/11); historical subparas (i)-(iii) (2009: 11/18, 2010: 10/17, 2011: 13/23) are recorded in amounts; note s. 121(b) has no 2006-2008 fraction in the consolidated text" = true ∧
    x.invoked "An individual may deduct from Part I tax otherwise payable the eligible dividend tax credit equal to the subparagraph 82(1)(b)(ii) gross-up multiplied by 6/11 for taxation years after 2011 (subpara (iv); formula operative for post-2011 years), or 11/18 (2009), 10/17 (2010), 13/23 (2011)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_121_B, and_assoc]

end rule_DIV_121_B

namespace rule_DIV_83_1

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_83_1.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_83_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "shareholder of public corporation" = true ∧
    x.premise "qualifying dividend has been paid by a public corporation to shareholders of a series of tax-deferred preferred shares of a class of the corporation's capital stock" = true ∧
    x.premise "the series of tax-deferred preferred shares was outstanding on March 31, 1977" = true ∧
    x.premise "for paragraph (b) adjusted cost base deduction: the tax-deferred preferred share of the corporation is owned by the shareholder" = true ∧
    x.defeats "82(1)(a)" = false ∧
    x.candidate "Where a public corporation pays a qualifying dividend on a series of tax-deferred preferred shares outstanding on March 31, 1977: (a) no part is included in any shareholder's income under Subdivision h, and (b) in computing the adjusted cost base of any tax-deferred preferred share owned by the shareholder, there shall be deducted an amount as provided by subparagraph 53(2)(a)(i)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_83_1, and_assoc]

end rule_DIV_83_1

namespace rule_DIV_83_2A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_83_2A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "private corporation" = true ∧
    x.candidate "Where after 1971 a dividend becomes payable by a private corporation and the corporation elects in prescribed manner and form for the full amount at or before the earlier of the payable time or first payment day, the dividend is deemed to be a capital dividend to the extent of the corporation's capital dividend account immediately before the particular time." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_83_2A, and_assoc]

end rule_DIV_83_2A

namespace rule_DIV_83_2B

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_83_2B.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_83_2B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "shareholder of private corporation" = true ∧
    x.premise "dividend becomes payable at a particular time after 1971 by a private corporation to shareholders of any class of shares of its capital stock" = true ∧
    x.premise "corporation elects in respect of the full amount of the dividend in prescribed manner and prescribed form" = true ∧
    x.premise "election is made at or before the earlier of the particular time and the first day on which any part of the dividend was paid" = true ∧
    x.defeats "82(1)(a)" = false ∧
    x.candidate "Where a private corporation makes a valid subsection 83(2) capital dividend election, no part of the dividend shall be included in computing the income of any shareholder of the corporation." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_83_2B, and_assoc]

end rule_DIV_83_2B

namespace rule_DIV_83_2_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_83_2_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "83(2)(a)" = false ∧
    x.defeats "83(2)(b)" = false ∧
    x.candidate "Notwithstanding subsection 83(2), where a dividend that, but for this subsection, would be a capital dividend is paid on a share acquired (or substituted for a share acquired) in a transaction or series one of the main purposes of which was to receive the dividend, (a) the dividend is deemed (other than for Part III and computing the payer's CDA) to be received and paid as a taxable dividend and not a capital dividend, and (b) paragraph 83(2)(b) does not apply." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_83_2_1, and_assoc]

end rule_DIV_83_2_1

namespace rule_DIV_83_2_2

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_83_2_2.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_83_2_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "it is reasonable to consider that all or substantially all of the payer's CDA immediately before the dividend became payable consisted of amounts other than:" = true ∧
    x.premise "(a) CDA para (b) amounts from purpose-acquired shares of another corporation (except dividends distributing another corporation's para (d) life-insurance CDA)" = true ∧
    x.premise "(b) s. 87(2)(z.1) amalgamation or winding-up CDA additions that would not have been added had the amalgamation, winding-up or series occurred/commenced after 4:00 p.m. EDT, September 25, 1987" = true ∧
    x.premise "(c) CDA added while the particular corporation was controlled directly or indirectly in any manner whatever by non-residents" = true ∧
    x.premise "(d) CDA from a capital gain accrued while the property (or substituted property) belonged to a non-resident-controlled corporation" = true ∧
    x.defeats "83(2.1)" = false ∧
    x.candidate "Subsection 83(2.1) does not apply to a s. 83(2) dividend paid to an individual where it is reasonable to consider that all or substantially all of the payer's CDA immediately before the dividend became payable consisted of amounts other than tainted amounts in paragraphs (a)-(d)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_83_2_2, and_assoc]

end rule_DIV_83_2_2

namespace rule_DIV_83_2_3

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_83_2_3.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_83_2_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "dividend is paid on a share of the capital stock of a corporation and an election is made under subsection 83(2) in respect of the dividend" = true ∧
    x.premise "it is reasonable to consider that the purpose of paying the dividend was to distribute an amount received by the corporation and included in its capital dividend account under paragraph (d) of the definition 'capital dividend account' in subsection 89(1)" = true ∧
    x.defeats "83(2.1)" = false ∧
    x.candidate "Subsection 83(2.1) does not apply to a s. 83(2) dividend where it is reasonable to consider that the purpose of paying the dividend was to distribute an amount included in the corporation's CDA under paragraph (d) (life insurance proceeds)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_83_2_3, and_assoc]

end rule_DIV_83_2_3

namespace rule_DIV_83_2_4

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_83_2_4.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_83_2_4 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "recipient corporation is related to the particular corporation (otherwise than by reason of a s. 251(5)(b) right)" = true ∧
    x.premise "it is reasonable to consider that all or substantially all of the payer's CDA consisted of amounts other than (a) look-through pre-Sept 25, 1987 4:00 p.m. EDT s. 87(2)(z.1)/para (b) CDA, (b) pre-relationship CDA, (c) CDA added under non-resident control, (d) capital gains accrued under non-resident control, and (e) capital gains accrued while held by a person not related to the related corporation" = true ∧
    x.defeats "83(2.1)" = false ∧
    x.candidate "Subsection 83(2.1) does not apply to a s. 83(2) dividend paid to a related corporation (other than by reason of a s. 251(5)(b) right) where it is reasonable to consider that all or substantially all of the payer's CDA immediately before the dividend became payable consisted of amounts other than tainted amounts in paragraphs (a)-(e): (a) look-through CDA para (b) from another corporation with pre-4:00 p.m. EDT Sept 25, 1987 s. 87(2)(z.1)/para (b) additions, (b) CDA of a corporation before it became related, (c) CDA added while non-resident-controlled, (d) gains accrued while property of a non-resident-controlled corporation, and (e) gains accrued while property of a person unrelated to the related corporation." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_83_2_4, and_assoc]

end rule_DIV_83_2_4

namespace rule_DIV_83_3

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_83_3.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_83_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "corporation" = true ∧
    x.premise "dividend became payable at a particular time after 1974 by a corporation to shareholders of any class of shares of its capital stock" = true ∧
    x.premise "subsection 83(1) or 83(2) would have applied to the dividend except that the election was not made on or before the required day" = true ∧
    x.premise "(a) the election is made in prescribed manner and prescribed form" = true ∧
    x.premise "(b) an estimate of the penalty in respect of that election is paid by the corporation when the election is made" = true ∧
    x.premise "(c) the directors or other persons legally entitled to administer the affairs of the corporation authorized the election before it is made" = true ∧
    x.defeats "83(1)" = false ∧
    x.defeats "83(2)(a)" = false ∧
    x.invoked "Where after 1974 a dividend became payable and s. 83(1) or (2) would have applied except that the election was not filed on time, the election is deemed made on time (at the earlier of the payable time or first payment day) if (a) made in prescribed manner and form, (b) an estimate of the s. 83(4) penalty is paid when making the election, and (c) the directors or legally entitled administrators authorized the election beforehand." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_83_3, and_assoc]

end rule_DIV_83_3

namespace rule_DIV_83_3_1A

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_83_3_1A.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_83_3_1A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "Minister" = true ∧
    x.premise "request relates to an election referred to in subsection 83(3)" = true ∧
    x.premise "Minister makes a written request served personally or by registered mail on the taxpayer" = true ∧
    x.invoked "The Minister may at any time, by written request served personally or by registered mail, request that a taxpayer make a late election referred to in subsection 83(3)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_83_3_1A, and_assoc]

end rule_DIV_83_3_1A

namespace rule_DIV_83_3_1B

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_83_3_1B.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_83_3_1B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "request relates to an election referred to in subsection 83(3)" = true ∧
    x.premise "written Ministerial request under subsection 83(3.1) was served personally or by registered mail on the taxpayer" = true ∧
    x.premise "taxpayer does not comply with the request within 90 days of service on the taxpayer" = true ∧
    x.defeats "83(3)" = false ∧
    x.candidate "Where a taxpayer served with a Ministerial request under subsection 83(3.1) does not comply within 90 days of service, subsection 83(3) does not apply to such an election made by the taxpayer." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_83_3_1B, and_assoc]

end rule_DIV_83_3_1B

namespace rule_DIV_83_4

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_83_4.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_83_4 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "corporation filing late s. 83(3) election" = true ∧
    x.premise "monthsLate = number of months or parts of months in the late period" = true ∧
    x.premise "both EN ('1% per annum ... for each month or part of a month') and FR ('1 % par année ... pour chaque mois ou partie de mois') give (1/1200) × dividend × monthsLate, intersecting the $500 × monthsLate/12 cap at exactly $50,000 dividend" = true ∧
    x.incident "The penalty for a late-filed paragraph 83(3)(a) election is the lesser of (a) 1% per annum of the dividend for each month or part of a month from the earlier of the payable time or first payment day until the election day (= 1/1200 × dividend × months), and (b) $500 × (months / 12)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_83_4, and_assoc]

end rule_DIV_83_4

namespace rule_DIV_83_5A

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_83_5A.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_83_5A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "Minister" = true ∧
    x.premise "Bilingual discrepancy (EN vs FR): EN states 'assess the penalty payable', whereas FR states 'calcule le montant de la pénalité payable' (compute rather than assess) before sending an 'avis de cotisation'" = true ∧
    x.performed "The Minister shall, with all due dispatch, examine each paragraph 83(3)(a) election, assess the penalty payable, and send a notice of assessment to the corporation." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_83_5A, and_assoc]

end rule_DIV_83_5A

namespace rule_DIV_83_5B

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_83_5B.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_83_5B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "corporation" = true ∧
    x.premise "Bilingual discrepancy (EN vs FR): EN requires payment of the excess of 'the penalty so assessed' over prior payments; FR reads 'du montant estimatif de la pénalité' (the estimated penalty), which read literally yields nil where the estimate was paid under s. 83(3)(b); encoding follows EN" = true ∧
    x.performed "The corporation shall pay forthwith to the Receiver General the amount, if any, by which the penalty so assessed exceeds the total of all amounts previously paid on account of that penalty." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_83_5B, and_assoc]

end rule_DIV_83_5B

namespace rule_DIV_83_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_83_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For subsection 83(1), 'qualifying dividend' means a dividend on shares of a prescribed tax-deferred preferred series of a public corporation that became payable after 1978 and not later than the applicable March 31, 1977 exchange/redemption date or October 1, 1991, except it is deemed not a qualifying dividend if the series terms changed after March 31, 1977 or additional shares were issued after March 31, 1977." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_83_6, and_assoc]

end rule_DIV_83_6

namespace rule_DIV_83_7

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_83_7 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For section 83, on a post-March 31, 1977 s. 87 amalgamation where a predecessor had a prescribed tax-deferred preferred series outstanding on March 31, 1977, (a) the series is deemed continued in the new shares and (b) the new corporation is deemed the same corporation as and a continuation of each such predecessor." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_83_7, and_assoc]

end rule_DIV_83_7

namespace rule_DIV_184_2

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_184_2.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_184_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "corporation" = true ∧
    x.premise "corporation elected under s. 83(2), 130.1(4) or 131(1) on the full original dividend" = true ∧
    x.premise "originalDividend > deemedCapitalDividend (for s. 83(2), deemedCapitalDividend = min(originalDividend, CDA))" = true ∧
    x.performed "If a corporation elects under subsection 83(2), 130.1(4) or 131(1) on the full amount of an original dividend and the full amount exceeds the portion deemed by that subsection to be a capital dividend or capital gains dividend, the corporation shall, at the time of the election, pay Part III tax equal to 3/5 (60%) of the excess." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_184_2, and_assoc]

end rule_DIV_184_2

namespace rule_DIV_184_3

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_184_3.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_184_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "corporation" = true ∧
    x.premise "corporation would, but for subsection 184(3), be required to pay Part III tax in respect of an excess referred to in subsection 184(2) on an original dividend payable at a particular time" = true ∧
    x.premise "corporation elects in prescribed manner on or before the day that is 90 days after the day of sending of the notice of assessment for the Part III tax" = true ∧
    x.premise "paragraph (b) applies to a part the corporation identifies in its election; that part is separate for all purposes of the Act only where the corporation has so elected in respect of it, otherwise it remains in the paragraph (c) taxable excess" = true ∧
    x.candidate "For an original dividend payable at a particular time, where a corporation would, but for subsection 184(3), be required to pay Part III tax in respect of an excess referred to in subsection (2), and the corporation elects in the prescribed manner on or before the day that is 90 days after the day of sending of the notice of assessment for that tax, the following rules apply: (a) the portion of the original dividend deemed under subsection 83(2), 130.1(4) or 131(1) to be a capital dividend or capital gains dividend, as the case may be, is deemed for the purposes of this Act to be the amount of a separate dividend that became payable at that time; (b) if the corporation identifies in its election any part of the excess, that part is, for the purposes of any election under subsection 83(2), 130.1(4) or 131(1) in respect of that part, and, where the corporation has so elected, for all purposes of the Act, deemed to be the amount of a separate dividend that became payable immediately after that time; (c) the amount by which the excess exceeds any portion deemed under paragraph (b) to be a separate dividend for all purposes of the Act is deemed to be a separate taxable dividend that became payable at that time; and (d) each person who held any of the issued shares of the class in respect of which the original dividend was paid is deemed (i) not to have received any portion of the original dividend, and (ii) to have received, at the time that any separate dividend determined under any of paragraphs (a) to (c) became payable, the proportion of that dividend that the number of shares of that class held by the person at the particular time is of the number of shares of that class outstanding at the particular time; for Part XIII, the separate dividend is deemed to be paid on the day that the election in respect of subsection 184(3) is made." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_184_3, and_assoc]

end rule_DIV_184_3

namespace rule_DIV_184_4

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_184_4.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_184_4 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "corporation and shareholders" = true ∧
    x.premise "(a) election under subsection 184(3) is made with the concurrence of the corporation and all its shareholders (i) who received or were entitled to receive all or any portion of the original dividend and (ii) whose addresses were known to the corporation" = true ∧
    x.premise "(b) either (i) the election is made on or before the day that is 30 months after the day on which the original dividend became payable, or (ii) each shareholder described in subparagraph (a)(i) concurs with the election" = true ∧
    x.defeats "184(3)" = false ∧
    x.candidate "A subsection 184(3) election is valid only if (a) made with the concurrence of the corporation and all shareholders who received or were entitled to receive all or any portion of the original dividend and whose addresses were known to the corporation, and (b) either (i) made on or before 30 months after the day the original dividend became payable, or (ii) each shareholder who received or was entitled to receive any portion concurs with the election." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_184_4, and_assoc]

end rule_DIV_184_4

namespace rule_DIV_184_4B

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_184_4B.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_184_4B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "Minister" = true ∧
    x.premise "mandatory assessment duty ('shall be made'; FR explicitly names the Minister: 'le ministre établit ... les cotisations voulues')" = true ∧
    x.performed "Where a subsection 184(3) election is made under subparagraph 184(4)(b)(ii) with the concurrence of every shareholder who received or was entitled to receive any portion of the original dividend, notwithstanding subsections 152(4) to (5), the Minister shall make any assessment of tax, interest and penalties payable by each of those shareholders for any taxation year that is necessary to take the corporation's election into account." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_184_4B, and_assoc]

end rule_DIV_184_4B

namespace rule_DIV_184_5

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_184_5.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_184_5 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "each person deemed by subsection 184(3) to have received a dividend at a particular time in respect of a subsection 184(3) election is also, at that particular time, a person all of whose taxable income is exempt from tax under Part I" = true ∧
    x.premise "for paragraph (b) validity: the subsection 184(3) election is made on or before the day that is 30 months after the day on which the original dividend became payable" = true ∧
    x.defeats "184(4)" = false ∧
    x.defeats "184(3)" = false ∧
    x.candidate "If every person deemed by subsection 184(3) to have received a dividend at a particular time is at that time wholly exempt from Part I tax on taxable income, (a) subsection 184(4) does not apply and (b) the election is valid only if made within 30 months after the original dividend became payable." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_184_5, and_assoc]

end rule_DIV_184_5

namespace rule_DIV_185_1_1

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_185_1_1.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_185_1_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "corporation" = true ∧
    x.premise "eeddAntiAvoidanceParaC = eeddAmount if paragraph (c) of s. 89(1) 'excessive eligible dividend designation' applies, else 0" = true ∧
    x.performed "A corporation that has made an excessive eligible dividend designation shall, on or before its balance-due day for the taxation year, pay Part III.1 tax equal to (a) 20% of the excessive eligible dividend designation, plus (b) an additional 10% (30% total) if the designation arises under paragraph (c) of the s. 89(1) definition (artificial GRIP/LRIP anti-avoidance)." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_185_1_1, and_assoc]

end rule_DIV_185_1_1

namespace rule_DIV_185_1_2

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_185_1_2.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_185_1_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "corporation" = true ∧
    x.premise "carve-out: excessive eligible dividend designation is not one described in paragraph 185.1(1)(b) (30% artificial/avoidance designation)" = true ∧
    x.premise "corporation would, without reference to subsection 185.1(2), be required to pay tax under subsection 185.1(1) in respect of an eligible dividend paid at a particular time" = true ∧
    x.premise "corporation elects in prescribed manner on or before 90 days after the day of sending the notice of assessment for that tax" = true ∧
    x.premise "extent limit (subparagraph (a)(ii)): amount claimed in the election may not exceed the excessive eligible dividend designation determined without reference to subsection 185.1(2)" = true ∧
    x.defeats "185.1(1)" = false ∧
    x.invoked "For an excessive eligible dividend designation not described in paragraph 185.1(1)(b), if the corporation elects in prescribed manner within 90 days after sending of the Part III.1 notice of assessment: (a) notwithstanding the s. 89(1) definition 'eligible dividend', the original dividend is deemed to be the amount, if any, by which it exceeds the claimed amount (not exceeding the EEDD), (b) the claimed amount is deemed a separate non-eligible taxable dividend paid immediately before, and (c)-(d) each shareholder is deemed not to have received the original dividend and instead to have received pro-rata portions of the reduced eligible dividend and separate non-eligible taxable dividend." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_185_1_2, and_assoc]

end rule_DIV_185_1_2

namespace rule_DIV_185_1_3

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_185_1_3.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_185_1_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "corporation and shareholders" = true ∧
    x.premise "(a) election under subsection 185.1(2) is made with the concurrence of the corporation and all its shareholders (i) who received or were entitled to receive all or any portion of the original dividend and (ii) whose addresses were known to the corporation" = true ∧
    x.premise "(b) either (i) the election is made on or before the day that is 30 months after the day on which the original dividend was paid, or (ii) each shareholder described in subparagraph (a)(i) concurs with the election" = true ∧
    x.defeats "185.1(2)" = false ∧
    x.candidate "A subsection 185.1(2) election is valid only if (a) made with the concurrence of the corporation and all shareholders who received or were entitled to receive all or any portion of the original dividend and whose addresses were known to the corporation, and (b) either (i) made on or before 30 months after the day the original dividend was paid, or (ii) each shareholder who received or was entitled to receive any portion concurs with the election." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_185_1_3, and_assoc]

end rule_DIV_185_1_3

namespace rule_DIV_185_1_3B

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_185_1_3B.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_185_1_3B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "Minister" = true ∧
    x.premise "mandatory assessment duty ('shall be made'; FR passive 'sont établies')" = true ∧
    x.performed "Where a subsection 185.1(2) election is made under subparagraph 185.1(3)(b)(ii) with the concurrence of every shareholder who received or was entitled to receive any portion of the original dividend, notwithstanding subsections 152(4) to (5), any assessment of tax, interest and penalties payable by each of those shareholders for any taxation year that is necessary to take the corporation's election into account shall be made." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_185_1_3B, and_assoc]

end rule_DIV_185_1_3B

namespace rule_DIV_185_1_4

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_185_1_4.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_185_1_4 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "each shareholder deemed by subsection 185.1(2) to have received a dividend at a particular time in respect of a subsection 185.1(2) election is also, at that particular time, a person all of whose taxable income is exempt from tax under Part I" = true ∧
    x.premise "for paragraph (b) validity: the subsection 185.1(2) election is made on or before the day that is 30 months after the day on which the original dividend was paid" = true ∧
    x.defeats "185.1(3)" = false ∧
    x.defeats "185.1(2)" = false ∧
    x.candidate "If every shareholder deemed by subsection 185.1(2) to have received a dividend at a particular time is wholly exempt from Part I tax on taxable income at that time, (a) subsection 185.1(3) does not apply and (b) the election is valid only if made within 30 months after the original dividend was paid." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_185_1_4, and_assoc]

end rule_DIV_185_1_4

namespace rule_DIV_112_1

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_112_1.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_112_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "corporation receiving taxable dividend" = true ∧
    x.premise "corporation receives a taxable dividend in a taxation year" = true ∧
    x.premise "(a) payer is a taxable Canadian corporation, OR (b) payer is a corporation resident in Canada (other than a non-resident-owned investment corporation or a corporation exempt from Part I tax) controlled by the receiving corporation" = true ∧
    x.invoked "Where a corporation in a taxation year receives a taxable dividend from (a) a taxable Canadian corporation or (b) a corporation resident in Canada (other than an NRO investment corporation or Part I tax-exempt corporation) controlled by it, an amount equal to the dividend may be deducted from the receiving corporation's income in computing its taxable income." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_112_1, and_assoc]

end rule_DIV_112_1

namespace rule_DIV_112_2

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_112_2.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_112_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "corporation receiving dividend from non-resident corporation" = true ∧
    x.premise "canadianIncomeRatio = payer's taxable income earned in Canada for preceding year / payer's hypothetical resident taxable income for preceding year (0 if denominator is 0)" = true ∧
    x.invoked "Where a corporation receives a dividend from a non-resident corporation (other than a foreign affiliate) taxable under s. 2(3) that has carried on business in Canada through a permanent establishment continuously since June 18, 1971, it may deduct in computing taxable income the proportion of the dividend that the payer's taxable income earned in Canada for the immediately preceding year is of what its taxable income would have been had it been resident in Canada throughout that year." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_112_2, and_assoc]

end rule_DIV_112_2

namespace rule_DIV_112_2_01

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_112_2_01.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_112_2_01 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "financial institution" = true ∧
    x.premise "dividend is received on a share by a corporation" = true ∧
    x.premise "(a) corporation is a financial institution at any time in the taxation year" = true ∧
    x.premise "(b) share is a mark-to-market property of the corporation for the year, or would be a mark-to-market property of the corporation for the year if held at any time in the year by the corporation" = true ∧
    x.defeats "112(1)" = false ∧
    x.defeats "112(2)" = false ∧
    x.performed "No deduction may be made under subsection 112(1) or (2) or 138(6) in computing the taxable income of a corporation for a taxation year in respect of a dividend received on a share if (a) the corporation is a financial institution at any time in the year and (b) the share is (or would if held by the corporation be) a mark-to-market property of the corporation for the year." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_112_2_01, and_assoc]

end rule_DIV_112_2_01

namespace rule_DIV_112_2_02

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_112_2_02 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For paragraph 112(2.01)(b): (a) a share (other than a share of a financial institution) is deemed mark-to-market property if it is (or would be if held) a tracking property of the corporation; and (b) a taxable preferred share is deemed not to be mark-to-market property unless it would be described in paragraph (a) without the financial-institution exclusion." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_112_2_02, and_assoc]

end rule_DIV_112_2_02

namespace rule_DIV_112_2_03

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_112_2_03.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_112_2_03 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "insurance corporation" = true ∧
    x.premise "dividend is received by an insurance corporation in a taxation year" = true ∧
    x.premise "(a)(i) received on a share (other than a tracking share described in subparagraph 112(2.02)(a)(i)) held in connection with an insurance contract entered into, issued or acquired in the ordinary course of an insurance business of the corporation, OR (a)(ii) deemed received via a mutual fund trust designation under subsection 104(19) on a unit held in connection with such an insurance contract" = true ∧
    x.premise "(b) dividend is identified in the corporation's return of income under Part I for the year" = true ∧
    x.defeats "112(2.01)" = false ∧
    x.candidate "Subsection 112(2.01) does not apply to a dividend received by an insurance corporation if (a) received on a non-tracking share (or designated under s. 104(19) on a mutual fund trust unit) held in connection with an insurance contract entered into, issued or acquired in the ordinary course of its insurance business, and (b) identified in its Part I return for the year." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_112_2_03, and_assoc]

end rule_DIV_112_2_03

namespace rule_DIV_112_2_1

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_112_2_1.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_112_2_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "specified financial institution" = true ∧
    x.premise "recipient is a specified financial institution" = true ∧
    x.premise "share was, at the time the dividend was received, a term preferred share (or deemed an ordinary-course term preferred share where a restricted financial institution receives a dividend from a mutual fund corporation or investment corporation after its subsection 131(10) election)" = true ∧
    x.premise "carve-out: excludes a dividend on a share of a corporation's capital stock that was not acquired in the ordinary course of the business carried on by the institution" = true ∧
    x.defeats "112(1)" = false ∧
    x.defeats "112(2)" = false ∧
    x.performed "No deduction may be made under subsection 112(1) or (2) in computing the taxable income of a specified financial institution for a dividend received on a term preferred share (unless acquired outside the ordinary course of business); if a restricted financial institution receives a dividend from a mutual fund or investment corporation after it elected under s. 131(10), the share is deemed a term preferred share acquired in the ordinary course of business." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_112_2_1, and_assoc]

end rule_DIV_112_2_1

namespace rule_DIV_112_2_2

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_112_2_2.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_112_2_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "corporation receiving dividend on guaranteed share" = true ∧
    x.premise "guarantor obligated at or immediately before the time the dividend was received (absolutely or contingently, immediately or in the future)" = true ∧
    x.premise "guarantee agreement includes lending funds or placing amounts on deposit with or on behalf of the particular corporation or a specified person in relation to it" = true ∧
    x.premise "covers loss limitation or earnings assurance in respect of the share or any other property" = true ∧
    x.defeats "112(1)" = false ∧
    x.defeats "112(2)" = false ∧
    x.performed "No deduction may be made under subsection 112(1), (2) or 138(6) in respect of a dividend received on a share issued after 8:00 p.m. EDT June 18, 1987 where (a) a guarantor (an SFI or specified person, other than the issuer or an individual other than a trust) is, at or immediately before the time the dividend was received, obligated under a guarantee agreement (including lending funds to or placing amounts on deposit with or on behalf of the particular corporation or a specified person in relation to it) given to ensure that (i) any loss the particular corporation or a specified person in relation to it may sustain on the share or any other property is limited, or (ii) it or a specified person will derive earnings on the share or any other property, and (b) the guarantee agreement was given as part of a transaction or series including the share issuance." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_112_2_2, and_assoc]

end rule_DIV_112_2_2

namespace rule_DIV_112_2_21

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_112_2_21.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_112_2_21 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a) share is at receipt time a financial-difficulty share described in paragraph (e) of 'term preferred share' in subsection 248(1); OR" = true ∧
    x.premise "(b) share is a grandfathered share, a taxable preferred share issued before December 16, 1987, or a prescribed share; OR" = true ∧
    x.premise "(c) share is a taxable preferred share issued after December 15, 1987 of a class listed on a designated stock exchange where all guarantee agreements were given by the issuer and/or persons related (otherwise than via paragraph 251(5)(b)) to the issuer — carve-out: unless at dividend payment time dividends on more than 10% of the guaranteed issued and outstanding shares are paid to the particular corporation or to it and specified persons; OR" = true ∧
    x.premise "(d) (i) share was not acquired by the particular corporation in the ordinary course of its business, (ii) guarantee agreement was not given in the ordinary course of the guarantor's business, and (iii) at dividend payment time, issuer is related (otherwise than via paragraph 251(5)(b)) to both the particular corporation and the guarantor" = true ∧
    x.defeats "112(2.2)" = false ∧
    x.candidate "Subsection 112(2.2) does not apply to a dividend received on (a) a financial-difficulty share in para (e) of 'term preferred share', (b) a grandfathered, pre-Dec 16, 1987 taxable preferred, or prescribed share, (c) a taxable preferred share issued after December 15, 1987 of a class listed on a designated stock exchange where all guarantee agreements were given by the issuer and/or persons related (otherwise than because of a s. 251(5)(b) right) to the issuer unless at the time the dividend is paid dividends on >10% of guaranteed shares are paid to the corporation/specified persons, or (d) a non-ordinary-course share/guarantee where at the time the dividend is paid the issuer is related (otherwise than because of a s. 251(5)(b) right) to both recipient and guarantor." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_112_2_21, and_assoc]

end rule_DIV_112_2_21

namespace rule_DIV_112_2_22

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_112_2_22 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For subsections 112(2.2) and (2.21): (a) a guarantee agreement given after 8:00 p.m. EDT June 18, 1987 (not under a prior written arrangement) deems the share issued at that time and the guarantee part of the issuance series; and (b) 'specified person' has the meaning in paragraph (h) of 'taxable preferred share' in s. 248(1)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_112_2_22, and_assoc]

end rule_DIV_112_2_22

namespace rule_DIV_112_2_3

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_112_2_3.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_112_2_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "corporation under dividend rental arrangement" = true ∧
    x.premise "dividend is received on a share of the capital stock of a corporation" = true ∧
    x.premise "there is, in respect of the share, a dividend rental arrangement of the particular corporation, a partnership of which the particular corporation is directly or indirectly a member, or a trust under which the particular corporation is a beneficiary" = true ∧
    x.defeats "112(1)" = false ∧
    x.defeats "112(2)" = false ∧
    x.performed "No deduction may be made under subsection 112(1) or (2) or 138(6) in computing a particular corporation's taxable income in respect of a dividend received on a share of the capital stock of a corporation where there is, in respect of the share, a dividend rental arrangement of the particular corporation, a partnership of which the particular corporation is directly or indirectly a member, or a trust under which the particular corporation is a beneficiary." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_112_2_3, and_assoc]

end rule_DIV_112_2_3

namespace rule_DIV_112_2_4

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_112_2_4.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_112_2_4 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "particular corporation computing taxable income in respect of dividend on non-exempt share" = true ∧
    x.premise "para (a) covers only loss-impact reduction (not earnings assurance) and applies where ANY person or partnership is obligated" = true ∧
    x.premise "Bilingual discrepancy (EN vs FR): EN para (b)(i) reads 'paragraph 251(5)(b)', whereas FR reads 'l'alinéa 251(1)b)'; encoding follows EN (consistent with s. 112(2.21))" = true ∧
    x.defeats "112(1)" = false ∧
    x.defeats "112(2)" = false ∧
    x.defeats "138(6)" = false ∧
    x.performed "No deduction may be made under subsection 112(1), (2) or 138(6) in computing the taxable income of a particular corporation in respect of a dividend received on a non-exempt share (the subject share) of the capital stock of another corporation where (a) any person or partnership was obligated (absolutely or contingently) to effect an undertaking, including a guarantee, covenant or agreement to purchase or repurchase the subject share, under which an investor is entitled (immediately or in the future) to receive or obtain any amount or benefit for the purpose of reducing the impact (in whole or in part) of any loss that an investor may sustain by virtue of the ownership, holding or disposition of the subject share and any property is used (in whole or in part, directly or indirectly in any manner whatever) to secure the undertaking, or (b) the consideration for which the subject share was issued, or any other property received directly or indirectly by an issuer from an investor (or property substituted therefor), is or includes (i) an investor obligation to make payments required to be included, in whole or in part, in computing the income of the issuer (other than an obligation of a corporation that, immediately before the subject share was issued, would be related to the corporation that issued the subject share if this Act were read without reference to paragraph 251(5)(b)) or (ii) a right to receive payments required to be included, in whole or in part, in computing the income of the issuer, held on condition that the right or property substituted therefor may revert or pass to an investor or a person or partnership to be determined by an investor, where that obligation or right was acquired by the issuer as part of a transaction or event or a series of transactions or events including the issuance or acquisition of the subject share (or a share for which the subject share was substituted)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_112_2_4, and_assoc]

end rule_DIV_112_2_4

namespace rule_DIV_112_2_5

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_112_2_5.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_112_2_5 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "dividend received on a share (EN: 'a dividend on a share'; FR: 'un dividende reçu sur une action')" = true ∧
    x.premise "having regard to all the circumstances, it may reasonably be considered that the share was issued or acquired as part of a transaction or event or a series of transactions or events that enabled any corporation to earn investment income (or any income substituted therefor)" = true ∧
    x.premise "as a result, the amount of the corporation's taxes payable under the Act for a taxation year is less than the amount that its taxes payable under the Act would be for the year if that investment income were the only income of the corporation for the year and all other taxation years and no amount were deductible under subsections 127(5) and 127.2(1) in computing its taxes payable under the Act" = true ∧
    x.defeats "112(2.4)" = false ∧
    x.candidate "Subsection 112(2.4) applies only in respect of a dividend received on a share (EN: 'a dividend on a share'; FR: 'un dividende reçu sur une action') where, having regard to all the circumstances, it may reasonably be considered that the share was issued or acquired as part of a transaction or event or a series of transactions or events that enabled any corporation to earn investment income (or any income substituted therefor) and, as a result, the amount of the corporation's taxes payable under the Act for a taxation year is less than the amount that its taxes payable under the Act would be for the year if that investment income were the only income of the corporation for the year and all other taxation years and no amount were deductible under subsections 127(5) and 127.2(1) in computing its taxes payable under the Act." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_112_2_5, and_assoc]

end rule_DIV_112_2_5

namespace rule_DIV_112_2_6_EXEMPT

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_112_2_6_EXEMPT x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For subsections 112(2.6) and 112(2.4), 'exempt share' means (a) a prescribed share, (b) a share of the capital stock of a corporation issued before 5:00 p.m. EST November 27, 1986, other than a share held at that time (i) by the issuer or (ii) by any person or partnership where the issuer may become entitled to receive any amount after that time by way of subscription proceeds or contribution of capital with respect to that share pursuant to an agreement made before that time, or (c) a financial-difficulty share in paragraph (e) of 'term preferred share' during its applicable period." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_112_2_6_EXEMPT, and_assoc]

end rule_DIV_112_2_6_EXEMPT

namespace rule_DIV_112_2_6_INVESTOR

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_112_2_6_INVESTOR x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For subsections 112(2.6) and 112(2.4), 'investor' means the particular corporation referred to in s. 112(2.4), any non-arm's-length person, and any partnership or trust of which either is a member or beneficiary, excluding the other (issuing) corporation." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_112_2_6_INVESTOR, and_assoc]

end rule_DIV_112_2_6_INVESTOR

namespace rule_DIV_112_2_6_ISSUER

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_112_2_6_ISSUER x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For subsections 112(2.6) and 112(2.4), 'issuer' means the other corporation referred to in s. 112(2.4), any non-arm's-length person, and any partnership or trust of which either is a member or beneficiary, excluding the particular (receiving) corporation." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_112_2_6_ISSUER, and_assoc]

end rule_DIV_112_2_6_ISSUER

namespace rule_DIV_112_2_7

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_112_2_7 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For the definition 'exempt share' in subsection 112(2.6), where after 5:00 p.m. EST November 27, 1986 the terms or conditions of a share or any agreement in respect of the share are changed or entered into by the corporation, the share is deemed issued at that time." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_112_2_7, and_assoc]

end rule_DIV_112_2_7

namespace rule_DIV_112_2_8

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_112_2_8 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For paragraph 112(2.4)(a), any loss an investor may sustain on the subject share is deemed to include any loss on an obligation or share issued or acquired as part of the transaction or series including the subject share." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_112_2_8, and_assoc]

end rule_DIV_112_2_8

namespace rule_DIV_112_2_9

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_112_2_9 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For subparagraph 112(2.4)(b)(i), where a corporation became related to another corporation for the purpose of avoiding any limitation on dividend deduction under subsection 112(1), 112(2) or 138(6), it is deemed not to be related to the other corporation." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_112_2_9, and_assoc]

end rule_DIV_112_2_9

namespace rule_DIV_112_3A

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_112_3A.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_112_3A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "individual disposing of capital property share" = true ∧
    x.premise "taxpayer is an individual (other than a trust); share is capital property (not partnership property)" = true ∧
    x.premise "capitalDivsOnShare excludes qualified dividends exempt under s. 112(3.01) (<=5% ownership and >=365-day holding)" = true ∧
    x.defeats "112(5.5)" = false ∧
    x.defeats "112(5.6)" = false ∧
    x.candidate "Subject to subsections 112(5.5) and (5.6), an individual's loss from disposing of a share that is capital property (other than partnership property) is deemed to be the loss determined without reference to s. 112(3) minus the lesser of (i) s. 83(2) capital dividends received on the share (not recharacterized under s. 83(2.1)) and (ii) the raw loss minus all taxable dividends received on the share." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_112_3A, and_assoc]

end rule_DIV_112_3A

namespace rule_DIV_112_3B

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_112_3B.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_112_3B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "corporation disposing of capital property share" = true ∧
    x.premise "taxpayer is a corporation; share is capital property (not partnership property)" = true ∧
    x.premise "dividend totals exclude qualified dividends exempt under s. 112(3.01) (<=5% ownership and >=365-day holding)" = true ∧
    x.defeats "112(5.5)" = false ∧
    x.defeats "112(5.6)" = false ∧
    x.candidate "Subject to subsections 112(5.5) and (5.6), a corporation's loss from disposing of a share that is capital property (other than partnership property) is deemed to be the raw loss minus the total of (i) taxable dividends deductible under s. 112, 115(1) or 138(6), (ii) s. 83(2) capital dividends (not deemed taxable under s. 83(2.1)), and (iii) life insurance capital dividends received on the share." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_112_3B, and_assoc]

end rule_DIV_112_3B

namespace rule_DIV_112_3_01

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_112_3_01.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_112_3_01 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "taxpayer disposing of capital property share" = true ∧
    x.premise "dividend is a qualified dividend (within subsection 112(6))" = true ∧
    x.premise "(a) taxpayer establishes that the dividend was received when the taxpayer and non-arm's-length persons did not own in total more than 5% of the issued shares of any class of the payer corporation's capital stock" = true ∧
    x.premise "(b) taxpayer establishes that the dividend was received on a share that the taxpayer owned throughout the 365-day period ending immediately before the disposition" = true ∧
    x.defeats "112(3)(a)" = false ∧
    x.defeats "112(3)(b)" = false ∧
    x.candidate "A qualified dividend is excluded from subparagraph 112(3)(a)(i) or paragraph 112(3)(b) if the taxpayer establishes that (a) it was received when the taxpayer and non-arm's-length persons did not own in total more than 5% of any class of issued shares of the payer, and (b) the taxpayer owned the share throughout the 365-day period ending immediately before the disposition." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_112_3_01, and_assoc]

end rule_DIV_112_3_01

namespace rule_DIV_112_3_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_112_3_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "member of partnership" = true ∧
    x.defeats "112(5.5)" = false ∧
    x.defeats "112(5.6)" = false ∧
    x.candidate "Subject to subsections 112(5.5) and (5.6), a member's (other than a partnership or mutual fund trust) share of a partnership's loss on disposing of a capital property share is reduced by (a) for an individual, min(s. 83(2) capital dividends, share of loss minus taxable dividends), (b) for a corporation, deductible taxable dividends + s. 83(2) capital dividends + LICDs, and (c) for a trust, taxable dividends or LICDs designated under s. 104(19)/(20) to a corporate, partnership or trust beneficiary." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_112_3_1, and_assoc]

end rule_DIV_112_3_1

namespace rule_DIV_112_3_11

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_112_3_11.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_112_3_11 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "member of partnership" = true ∧
    x.premise "dividend is a qualified dividend (within subsection 112(6))" = true ∧
    x.premise "(a) taxpayer establishes that the dividend was received when the particular partnership, the taxpayer, and persons not dealing at arm's length with the taxpayer did not hold in total more than 5% of the issued shares of any class of the payer corporation's capital stock" = true ∧
    x.premise "(b) taxpayer establishes that the dividend was received on a share that the particular partnership held throughout the 365-day period ending immediately before the disposition" = true ∧
    x.defeats "112(3.1)" = false ∧
    x.candidate "A qualified dividend is excluded from subparagraph 112(3.1)(a)(i) or paragraph 112(3.1)(b) or (c) if the taxpayer establishes that (a) the partnership, taxpayer and non-arm's-length persons held <=5% of any class of issued shares of the payer when received, and (b) the partnership held the share throughout the 365-day period ending immediately before disposition." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_112_3_11, and_assoc]

end rule_DIV_112_3_11

namespace rule_DIV_112_3_12

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_112_3_12.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_112_3_12 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "trust member of partnership" = true ∧
    x.premise "taxable dividend received on a share is designated under subsection 104(19) by a particular trust in respect of a beneficiary that was a partnership or trust" = true ∧
    x.premise "particular trust establishes that the dividend was received by an individual (other than a trust)" = true ∧
    x.defeats "112(3.1)" = false ∧
    x.candidate "A taxable dividend received on a share and designated under s. 104(19) by a trust to a partnership or trust beneficiary is excluded from paragraph 112(3.1)(c) where the trust establishes it was received by an individual (other than a trust)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_112_3_12, and_assoc]

end rule_DIV_112_3_12

namespace rule_DIV_112_3_2

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_112_3_2.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_112_3_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "trust (other than a mutual fund trust)" = true ∧
    x.premise "applies to a trust (other than a mutual fund trust) disposing of a share that is capital property of the trust" = true ∧
    x.premise "GRE 50% cushion requires three cumulative conditions: (1) graduated rate estate, (2) share acquired as a consequence of the individual's death, and (3) disposition during the trust's first 3 taxation years" = true ∧
    x.premise "clause (a)(ii)(C) qualified-dividend carve-out requires BOTH cumulative tests established by the trust: (I) share owned throughout the 365-day period ending immediately before the disposition AND (II) strict aggregate ownership ('less than 5%' / 'moins de 5 %', unlike 'not more than 5%' in s. 112(3.01)/(3.31)) by the trust, the beneficiary, and persons not dealing at arm's length with the beneficiary" = true ∧
    x.defeats "112(5.5)" = false ∧
    x.defeats "112(5.6)" = false ∧
    x.candidate "Subject to subsections 112(5.5) and (5.6), the loss of a trust (other than a mutual fund trust) on disposing of a capital property share is reduced by (a) the amount, if any, by which non-excluded s. 83(2) capital dividends (capped at the loss determined without reference to s. 112(3.2) minus taxable dividends on the share (A) received by the trust, (B) designated under s. 104(19) to a non-trust individual beneficiary, or (C) qualified dividends designated under s. 104(19) to a corporate, partnership or trust beneficiary where the trust establishes that (I) it owned the share throughout the 365-day period ending immediately before the disposition and (II) the dividend was received while the trust, the beneficiary and persons not dealing at arm's length with the beneficiary owned in total less than 5% of the issued shares of any class of the payer corporation) exceed, if the trust is an individual's graduated rate estate, the share was acquired as a consequence of the individual's death, and the disposition occurs during the trust's first 3 taxation years, 1/2 of the lesser of the loss and the individual's capital gain on death, plus (b) taxable dividends designated under s. 104(19) and life insurance capital dividends designated under s. 104(20) to a corporate, partnership or trust beneficiary." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_112_3_2, and_assoc]

end rule_DIV_112_3_2

namespace rule_DIV_112_3_3

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_112_3_3.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_112_3_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "trust after s. 104(4) deemed disposition" = true ∧
    x.premise "applies only to dividends received on the share after the time the trust acquired it under s. 104(4)" = true ∧
    x.premise "clause (a)(ii)(C) qualified-dividend carve-out requires BOTH cumulative tests established by the trust: (I) share owned throughout the 365-day period ending immediately before the disposition AND (II) strict aggregate ownership ('less than 5%' / 'moins de 5 %', distinct from 'not more than 5%' in s. 112(3.31)) by the trust, the beneficiary, and persons not dealing at arm's length with the beneficiary" = true ∧
    x.candidate "Notwithstanding subsection 112(3.2), where a trust acquired a share under s. 104(4) (21-year or spousal/alter-ego deemed disposition), its loss on a subsequent disposition is reduced using dividends received on the share after that time only, by (a) the amount, if any, by which non-excluded s. 83(2) capital dividends received after that time (capped at the loss determined without reference to ss. 112(3.2) and (3.3) minus post-s. 104(4) taxable dividends (A) received by the trust, (B) designated under s. 104(19) to a non-trust individual beneficiary, or (C) qualified dividends designated under s. 104(19) to a corporate, partnership or trust beneficiary where the trust establishes that (I) it owned the share throughout the 365-day period ending immediately before the disposition and (II) the dividend was received when the trust, the beneficiary and persons not dealing at arm's length with the beneficiary owned in total less than 5% of the issued shares of any class of the payer corporation) exceed 1/2 of the lesser of the loss and the trust's s. 104(4) capital gain, plus (b) taxable dividends received after that time and designated under s. 104(19) to corporate, partnership or trust beneficiaries." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_112_3_3, and_assoc]

end rule_DIV_112_3_3

namespace rule_DIV_112_3_31

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_112_3_31.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_112_3_31 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "trust" = true ∧
    x.premise "dividend is a qualified dividend received by a trust (FR notes s. 112(3.2)(b) applies to the extent it is a life insurance capital dividend)" = true ∧
    x.premise "(a)(i) if designated by the trust under subsection 104(19) or 104(20) to a beneficiary, the trust establishes that when received, the trust, the beneficiary, and persons not dealing at arm's length with the beneficiary did not own in total more than 5% of the issued shares of any class of the payer's capital stock; OR (a)(ii) in any other case, the trust and persons not dealing at arm's length with the trust did not own in total more than 5%" = true ∧
    x.premise "(b) trust establishes that the dividend was received on a share owned by the trust throughout the 365-day period ending immediately before the disposition" = true ∧
    x.defeats "112(3.2)" = false ∧
    x.defeats "112(3.3)" = false ∧
    x.candidate "A qualified dividend received by a trust is excluded from subparagraph 112(3.2)(a)(i), (3.2)(b)(ii) or (3.3)(a)(i) if the trust establishes continuous 365-day trust ownership ending immediately before disposition and that when received: (a)(i) for a dividend designated under s. 104(19) or (20), the trust, the beneficiary, and persons not dealing at arm's length with the beneficiary did not own >5% of any class of issued shares of the payer; or (a)(ii) in any other case, the trust and persons not dealing at arm's length with the trust did not own >5% of any class." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_112_3_31, and_assoc]

end rule_DIV_112_3_31

namespace rule_DIV_112_3_32

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_112_3_32.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_112_3_32 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "trust" = true ∧
    x.premise "dividend is a qualified taxable dividend received on the share and designated under subsection 104(19) by the trust in respect of a corporate, partnership, or trust beneficiary" = true ∧
    x.premise "trust establishes either that the dividend was received by an individual (other than a trust), OR both: (a) when received, the trust, the beneficiary, and persons not dealing at arm's length with the beneficiary did not own in total more than 5% of the issued shares of any class of the payer's capital stock, and (b) the trust owned the share throughout the 365-day period ending immediately before the disposition" = true ∧
    x.defeats "112(3.2)" = false ∧
    x.defeats "112(3.3)" = false ∧
    x.candidate "A qualified dividend that is a taxable dividend received on the share and designated under subsection 104(19) by the trust in respect of a beneficiary that was a corporation, partnership or trust is excluded from paragraph 112(3.2)(b) or (3.3)(b) if the trust establishes that the dividend was received by an individual (other than a trust) OR that (a) it was received when the trust, the beneficiary, and persons with whom the beneficiary was not dealing at arm's length did not own in total more than 5% of the issued shares of any class of the capital stock of the payer corporation, and (b) it was received on a share that the trust owned throughout the 365-day period ending immediately before the disposition." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_112_3_32, and_assoc]

end rule_DIV_112_3_32

namespace rule_DIV_112_4

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_112_4.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_112_4 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "taxpayer (other than a trust) disposing of non-capital-property share" = true ∧
    x.premise "Bilingual discrepancy (EN vs FR): EN para (c)(i) includes 'section 113', whereas FR omits 'l'article 113' (though FR s. 112(4.1)(a)(i) includes it); encoding follows EN" = true ∧
    x.defeats "112(5.5)" = false ∧
    x.defeats "112(5.6)" = false ∧
    x.candidate "Subject to subsections 112(5.5) and (5.6), a taxpayer's (other than a trust) loss on disposing of a non-capital-property share is deemed to be the raw loss minus (a) for an individual (resident payer), all dividends received, (b) for a partnership, all dividends received, and (c) for a corporation, deductible taxable dividends (ss. 112, 113, 115(1), 138(6)) plus non-taxable dividends received on the share." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_112_4, and_assoc]

end rule_DIV_112_4

namespace rule_DIV_112_4_01

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_112_4_01.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_112_4_01 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "taxpayer disposing of non-capital-property share" = true ∧
    x.premise "dividend is a qualified dividend (within subsection 112(6))" = true ∧
    x.premise "(a) taxpayer establishes that the dividend was received when the taxpayer and non-arm's-length persons did not own in total more than 5% of the issued shares of any class of the payer corporation's capital stock" = true ∧
    x.premise "(b) taxpayer establishes that the dividend was received on a share owned by the taxpayer throughout the 365-day period ending immediately before the disposition" = true ∧
    x.defeats "112(4)" = false ∧
    x.candidate "A qualified dividend is not included in the total determined under paragraph 112(4)(a), (b) or (c) if the taxpayer establishes that (a) it was received when the taxpayer and persons with whom the taxpayer was not dealing at arm's length did not own in total more than 5% of the issued shares of any class of the capital stock of the payer corporation, and (b) it was received on a share that the taxpayer owned throughout the 365-day period ending immediately before the disposition." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_112_4_01, and_assoc]

end rule_DIV_112_4_01

namespace rule_DIV_112_4_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_112_4_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "shareholder holding shares as inventory" = true ∧
    x.candidate "For section 10 inventory valuation, the fair market value at any time of a share is deemed to be its FMV plus non-excluded dividends received before that time ((a) deductible taxable + non-taxable dividends for a corporation, (b) all dividends for a partnership, (c) all dividends from a resident corporation for an individual, ignoring s. 104(19) for a trust)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_112_4_1, and_assoc]

end rule_DIV_112_4_1

namespace rule_DIV_112_4_11

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_112_4_11.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_112_4_11 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "shareholder holding shares as inventory" = true ∧
    x.premise "dividend is a qualified dividend (within subsection 112(6))" = true ∧
    x.premise "(a) shareholder establishes that the dividend was received while the shareholder and non-arm's-length persons did not hold in total more than 5% of the issued shares of any class of the payer corporation's capital stock" = true ∧
    x.premise "(b) shareholder establishes that the dividend was received on a share held by the shareholder throughout the 365-day period ending at the subsection 112(4.1) valuation time" = true ∧
    x.defeats "112(4.1)" = false ∧
    x.candidate "A qualified dividend is not included in the total determined under paragraph 112(4.1)(a), (b) or (c) if the shareholder establishes that (a) it was received while the shareholder and persons with whom the shareholder was not dealing at arm's length did not hold in total more than 5% of the issued shares of any class of the capital stock of the payer corporation, and (b) it was received on a share that the shareholder held throughout the 365-day period ending at the time referred to in subsection 112(4.1)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_112_4_11, and_assoc]

end rule_DIV_112_4_11

namespace rule_DIV_112_4_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_112_4_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "trust disposing of non-capital-property share" = true ∧
    x.defeats "112(5.5)" = false ∧
    x.defeats "112(5.6)" = false ∧
    x.candidate "Subject to subsections 112(5.5) and (5.6), a trust's loss on disposing of a non-capital-property share is deemed to be its raw loss minus (a) dividends received by the trust not designated under s. 104(20) and (b) dividends received and designated under s. 104(19) or (20) to a beneficiary." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_112_4_2, and_assoc]

end rule_DIV_112_4_2

namespace rule_DIV_112_4_21

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_112_4_21.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_112_4_21 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "trust" = true ∧
    x.premise "dividend is a qualified dividend (within subsection 112(6))" = true ∧
    x.premise "(a) taxpayer establishes that the dividend was received when the trust and persons not dealing at arm's length with the trust did not own in total more than 5% of the issued shares of any class of the payer corporation's capital stock" = true ∧
    x.premise "(b) taxpayer establishes that the dividend was received on a share owned by the trust throughout the 365-day period ending immediately before the disposition" = true ∧
    x.defeats "112(4.2)" = false ∧
    x.candidate "A qualified dividend is excluded from paragraph 112(4.2)(a) if the taxpayer establishes <=5% trust/non-arm's-length ownership when received and continuous 365-day trust ownership ending immediately before disposition." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_112_4_21, and_assoc]

end rule_DIV_112_4_21

namespace rule_DIV_112_4_22

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_112_4_22.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_112_4_22 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "trust" = true ∧
    x.premise "dividend is a qualified dividend (within subsection 112(6))" = true ∧
    x.premise "(a) taxpayer establishes that the dividend was received when the trust, the beneficiary, and persons not dealing at arm's length with the beneficiary did not own in total more than 5% of the issued shares of any class of the payer corporation's capital stock" = true ∧
    x.premise "(b) taxpayer establishes that the dividend was received on a share owned by the trust throughout the 365-day period ending immediately before the disposition" = true ∧
    x.defeats "112(4.2)" = false ∧
    x.candidate "A qualified dividend is excluded from paragraph 112(4.2)(b) if the taxpayer establishes <=5% trust/beneficiary/non-arm's-length ownership when received and continuous 365-day trust ownership ending immediately before disposition." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_112_4_22, and_assoc]

end rule_DIV_112_4_22

namespace rule_DIV_112_5

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_112_5.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_112_5 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "financial institution" = true ∧
    x.premise "(a) taxpayer is a financial institution in the taxation year" = true ∧
    x.premise "(b) share is a mark-to-market property for the taxation year" = true ∧
    x.premise "(c) taxpayer received (i) a dividend on the share when the taxpayer and non-arm's-length persons held in total more than 5% of the issued shares of any class of the payer's capital stock, or (ii) a dividend on the share under subsection 84(3)" = true ∧
    x.defeats "112(5.2)" = false ∧
    x.candidate "Subsection 112(5.2) applies to a share disposition in a taxation year where (a) the taxpayer is a financial institution, (b) the share is mark-to-market property, and (c) the taxpayer received either a dividend while holding >5% (with non-arm's-length persons) of any class or a s. 84(3) deemed redemption dividend." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_112_5, and_assoc]

end rule_DIV_112_5

namespace rule_DIV_112_5_1

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_112_5_1.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_112_5_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "financial institution" = true ∧
    x.premise "(a) disposition of the share is an actual disposition" = true ∧
    x.premise "(b) taxpayer did not hold the share throughout the 365-day period ending immediately before the disposition" = true ∧
    x.premise "(c) share was a mark-to-market property of the taxpayer for a taxation year beginning after October 1994 in which the taxpayer was a financial institution" = true ∧
    x.defeats "112(5.2)" = false ∧
    x.candidate "Subsection 112(5.2) applies to an actual share disposition where the taxpayer did not hold the share throughout the preceding 365-day period and the share was mark-to-market property of the taxpayer in a post-October 1994 taxation year in which it was a financial institution." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_112_5_1, and_assoc]

end rule_DIV_112_5_1

namespace rule_DIV_112_5_2

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_112_5_2.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_112_5_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "taxpayer disposing of MTM share" = true ∧
    x.premise "inner (C - D) can be positive or negative; outer A + B - (C - D) is floored at nil via s. 257" = true ∧
    x.premise "B(b)(i) counterfactual cost disregards paras 87(2)(e.2) and (e.4), 88(1)(c), 138(11.5)(e), 142.5(2)(b), s. 85(1) (where required by 138(11.5)(e)), and para 142.6(1)(d)" = true ∧
    x.defeats "112(5.3)" = false ∧
    x.candidate "Subject to subsection 112(5.3), where subsection 112(5) or (5.1) applies, the taxpayer's proceeds of disposition of the share are deemed to be A + B - (C - D) (floored at nil by s. 257), where A is raw proceeds, B is (a) total qualifying dividends in subpara (b)(ii) ((A) corp deductible taxable dividends under s. 112/115(1)/138(6), (B) partnership members' deductible taxable dividends, (C) trust s. 104(19) designated taxable dividends, (D) non-taxable dividends) if a s. 84(3) dividend was received or (b) otherwise the lesser of that total and the raw loss computed with cost determined without reference to ss. 87(2)(e.2)/(e.4), 88(1)(c), 138(11.5)(e), 142.5(2)(b), 85(1) via 138(11.5)(e), and 142.6(1)(d), C is prior deemed-disposition increases under s. 112(5.2) or loss reductions under ss. 112(3), (3.1), (3.2), (4) or (4.2), and D is prior deemed-disposition decreases under s. 112(5.2)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_112_5_2, and_assoc]

end rule_DIV_112_5_2

namespace rule_DIV_112_5_21

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_112_5_21.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_112_5_21 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "taxpayer disposing of MTM share" = true ∧
    x.premise "carve-out: does not apply to a dividend received under subsection 84(3)" = true ∧
    x.premise "unless (a) received when taxpayer and non-arm's-length persons held in total more than 5% of the issued shares of any class of the payer corporation's capital stock, or (b) share was not held by taxpayer throughout the 365-day period ending immediately before the disposition" = true ∧
    x.defeats "112(5.2)" = false ∧
    x.candidate "A dividend (other than a s. 84(3) deemed dividend) is excluded from subparagraph (b)(ii) of B in subsection 112(5.2) unless (a) received while holding >5% (with non-arm's-length persons) of any class, or (b) the share was not held throughout the preceding 365-day period." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_112_5_21, and_assoc]

end rule_DIV_112_5_21

namespace rule_DIV_112_5_3

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_112_5_3.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_112_5_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "for the purpose of determining the cost of a share to a taxpayer" = true ∧
    x.premise "on a deemed reacquisition of the share after a deemed disposition of the share" = true ∧
    x.defeats "112(5.2)" = false ∧
    x.candidate "For determining the cost of a share on a deemed reacquisition after a deemed disposition, proceeds of disposition are determined without regard to subsection 112(5.2)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_112_5_3, and_assoc]

end rule_DIV_112_5_3

namespace rule_DIV_112_5_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_112_5_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "112(5)" = false ∧
    x.defeats "112(5.1)" = false ∧
    x.candidate "On a share disposition: (a) subsections 112(5) and (5.1) apply without regard to prior deemed dispositions/reacquisitions, and (b) total amounts under s. 112(5.2) are determined from actual acquisition." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_112_5_4, and_assoc]

end rule_DIV_112_5_4

namespace rule_DIV_112_5_5

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_112_5_5.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_112_5_5 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "disposition of the share occurs in a taxation year that begins after October 1994" = true ∧
    x.premise "(a) share is a mark-to-market property for the year and taxpayer is a financial institution in the year, OR (b) subsection 112(5.2) applies to the disposition" = true ∧
    x.defeats "112(3)(a)" = false ∧
    x.defeats "112(3)(b)" = false ∧
    x.defeats "112(3.01)" = false ∧
    x.defeats "112(3.1)" = false ∧
    x.defeats "112(3.11)" = false ∧
    x.defeats "112(3.12)" = false ∧
    x.defeats "112(3.2)" = false ∧
    x.defeats "112(3.3)" = false ∧
    x.defeats "112(3.31)" = false ∧
    x.defeats "112(3.32)" = false ∧
    x.defeats "112(4)" = false ∧
    x.defeats "112(4.2)" = false ∧
    x.candidate "Subsections 112(3) to (4) and (4.2) do not apply to a share disposition in a post-October 1994 taxation year where (a) the share is mark-to-market property of a financial institution, or (b) subsection 112(5.2) applies." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_112_5_5, and_assoc]

end rule_DIV_112_5_5

namespace rule_DIV_112_5_6

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_112_5_6.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_112_5_6 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a) disposition occurs (i) because of subsection 142.5(2) in a taxation year that includes October 31, 1994, or (ii) because of paragraph 142.6(1)(b) after October 30, 1994; OR" = true ∧
    x.premise "(b) share was a mark-to-market property of the taxpayer for a taxation year that begins after October 1994 in which the taxpayer was a financial institution" = true ∧
    x.defeats "112(3.01)" = false ∧
    x.defeats "112(3.11)" = false ∧
    x.defeats "112(3.2)" = false ∧
    x.defeats "112(3.3)" = false ∧
    x.defeats "112(3.31)" = false ∧
    x.defeats "112(3.32)" = false ∧
    x.defeats "112(4.01)" = false ∧
    x.defeats "112(4.21)" = false ∧
    x.defeats "112(4.22)" = false ∧
    x.candidate "In applying subsections 112(3) to (4) and (4.2), the 365-day holding-period exceptions (ss. 112(3.01)(b), (3.11)(b), (3.2)(a)(ii)(C)(I), (3.3)(a)(ii)(C)(I), (3.31)(b), (3.32)(b), (4.01)(b), (4.21)(b), (4.22)(b)) are disregarded where (a) the disposition occurs under s. 142.5(2) in a taxation year including October 31, 1994 or under s. 142.6(1)(b) after October 30, 1994, or (b) the share was MTM property of a financial institution in a taxation year beginning after October 1994." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_112_5_6, and_assoc]

end rule_DIV_112_5_6

namespace rule_DIV_112_6A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_112_6A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For section 112, 'dividend' and 'taxable dividend' do not include a capital gains dividend (s. 131(1)) or a pre-April 1977 Part VII tax dividend." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_112_6A, and_assoc]

end rule_DIV_112_6A

namespace rule_DIV_112_6B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_112_6B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For section 112, one corporation is controlled by another corporation if more than 50% of its issued share capital (having full voting rights under all circumstances) belongs to the other corporation, to persons not dealing at arm's length with it, or to both combined." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_112_6B, and_assoc]

end rule_DIV_112_6B

namespace rule_DIV_112_6C

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_112_6C x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For section 112, 'financial institution', 'mark-to-market property' and 'tracking property' have the same meaning as in subsection 142.2(1) (outside this block)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_112_6C, and_assoc]

end rule_DIV_112_6C

namespace rule_DIV_112_6_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_112_6_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For section 112, a dividend on a share is a 'qualified dividend' to the extent that (a) it is not a s. 84(3) deemed redemption dividend, or (b) if received under s. 84(3): (i) if held by an individual (other than a trust), received by the individual; (ii) if held by a corporation, received while a private corporation from another private corporation; (iii) if held by a trust, (A) received by the trust, (B) designated under s. 104(19) to a beneficiary who is (I) an individual other than a trust, (II) a private corporation from another private corporation, (III) another trust that does not designate under s. 104(19), or (IV) a partnership all of whose members are persons in (I)-(III), or (C) designated to another trust or partnership where the trust establishes it is received by a person in (B)(I)-(III); or (iv) if held by a partnership, (A) included in income of a member who is (I) an individual or (II) a private corporation from another private corporation, or (B) designated under s. 104(19) by a trust member to a beneficiary in (iii)(B)(I)-(IV) or described in (iii)(C)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_112_6_1, and_assoc]

end rule_DIV_112_6_1

namespace rule_DIV_112_7

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_112_7 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Where a new share is acquired in exchange for an old share under s. 51, 85.1, 86 or 87, for subsections 112(3) to (3.32) the new share is deemed the same share as the old share, except (a) dividends on the old share carry over pro-rata by post-exchange ACB and (b) the resulting loss reduction cannot exceed the same pro-rata share of the old share's pre-exchange ACB." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_112_7, and_assoc]

end rule_DIV_112_7

namespace rule_DIV_112_8

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_112_8 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "If a synthetic disposition arrangement with a synthetic disposition period of 30 days or more is entered into for a taxpayer's property, for paragraphs (3.01)(b), (3.11)(b), subclauses (3.2)(a)(ii)(C)(I), (3.3)(a)(ii)(C)(I), paragraphs (3.31)(b), (3.32)(b), (4.01)(b), (4.11)(b), (4.21)(b), (4.22)(b), (5.1)(b), (5.21)(b) and subsection (9), the taxpayer is deemed not to own the property during the synthetic disposition period." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_112_8, and_assoc]

end rule_DIV_112_8

namespace rule_DIV_112_9

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_112_9.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_112_9 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "property is owned by a taxpayer in respect of a synthetic disposition arrangement" = true ∧
    x.premise "taxpayer owned the property throughout the 365-day period (determined without reference to subsection 112(9)) ending immediately before the synthetic disposition period of the arrangement" = true ∧
    x.defeats "112(8)" = false ∧
    x.candidate "Subsection 112(8) does not apply to a property under a synthetic disposition arrangement if the taxpayer owned the property throughout the 365-day period (determined without reference to s. 112(9)) ending immediately before the synthetic disposition period." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_112_9, and_assoc]

end rule_DIV_112_9

namespace rule_DIV_112_9_1

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_112_9_1.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_112_9_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "applies only for the purpose of paragraph 112(5.21)(b)" = true ∧
    x.premise "dividend is received on a share referred to in paragraph (a) of the description of B in subsection 112(5.2)" = true ∧
    x.premise "dividend is received during a synthetic disposition period of a synthetic disposition arrangement in respect of that share" = true ∧
    x.defeats "112(8)" = false ∧
    x.candidate "Subsection 112(8) does not apply for paragraph 112(5.21)(b) in respect of a dividend received on a share referred to in paragraph (a) of B in s. 112(5.2) during a synthetic disposition period." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_112_9_1, and_assoc]

end rule_DIV_112_9_1

namespace rule_DIV_112_10

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_112_10 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For subsections 112(3), (3.1), (4), (4.1) and (5.2), if a synthetic equity arrangement is in respect of a number of identical shares that is less than the total number of such identical shares owned by a person or partnership at that time and in respect of which there is no other synthetic equity arrangement, it is deemed to be in respect of those identical shares in FIFO order (the order acquired)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_112_10, and_assoc]

end rule_DIV_112_10

namespace rule_DIV_112_11

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_112_11.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_112_11 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "taxpayer holding non-capital partnership interest" = true ∧
    x.premise "partnership interest is property (other than capital property) of the taxpayer" = true ∧
    x.premise "partnership (or another partnership of which it is directly or indirectly a member) realized a loss from the disposition of a corporate share in a fiscal period including that time or a prior fiscal period" = true ∧
    x.premise "extent limit: only to the extent that the taxpayer's share of the partnership loss has not previously reduced the taxpayer's cost of the partnership interest under subsection 112(11)" = true ∧
    x.defeats "112(3.1)" = false ∧
    x.defeats "112(4)" = false ∧
    x.defeats "112(5.2)" = false ∧
    x.performed "In computing the cost of a non-capital-property partnership interest, there is to be deducted the taxpayer's share of any partnership loss from the disposition by the partnership (or another partnership of which it is directly or indirectly a member) of a corporate share in a fiscal period including that time or a prior fiscal period, computed without reference to subsections 112(3.1), (4) and (5.2), to the extent not previously deducted under s. 112(11)." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_112_11, and_assoc]

end rule_DIV_112_11

namespace rule_DIV_112_12

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_112_12 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "112(3.1)" = false ∧
    x.defeats "112(4)" = false ∧
    x.defeats "112(5.2)" = false ∧
    x.candidate "For subsection 112(11), if a taxpayer disposes of a partnership interest at a particular time, the taxpayer's share of partnership share loss is computed as if (a) each partnership's fiscal period ended immediately before the time immediately before the particular time, (b) all corporate shares held at the particular time were disposed of immediately before fiscal period-end for FMV, and (c) each member were allocated its specified-proportion share of any loss computed without reference to subsections 112(3.1), (4) and (5.2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_112_12, and_assoc]

end rule_DIV_112_12

namespace rule_DIV_112_13

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_112_13.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_112_13 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "transferee acquiring partnership interest" = true ∧
    x.premise "for the purposes of subsection 112(11)" = true ∧
    x.premise "transferee acquires an interest in a partnership at any time from a transferor" = true ∧
    x.premise "carve-out: excludes any amount to which subsection 112(3.1) would apply" = true ∧
    x.performed "For subsection 112(11), if a transferee acquires a partnership interest from a transferor, there is to be added to the transferee's cost the total amounts deducted from the transferor's cost under s. 112(11) (other than amounts to which s. 112(3.1) would apply)." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_112_13, and_assoc]

end rule_DIV_112_13

namespace rule_DIV_129_1A

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_129_1A.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_129_1A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "Minister" = true ∧
    x.premise "Part I return filed within 3 years after the end of the taxation year" = true ∧
    x.premise "taxable dividends paid on shares of capital stock in the year at a time when the corporation was a private corporation (or deemed private under s. 186(5))" = true ∧
    x.premise "38 1/3% = 115/300; asymmetric waterfall allows non-eligible dividends to spill over into remaining ERDTOH but eligible dividends never draw from NERDTOH" = true ∧
    x.invoked "Where a corporation's Part I return for a taxation year is filed within 3 years after year-end, the Minister may on sending the notice of assessment refund without application the corporation's 'dividend refund' in respect of taxable dividends paid while a private corporation, equal to: (i) for eligible dividends, min(38 1/3% × eligible dividends paid, ERDTOH at year-end), plus (ii) for non-eligible taxable dividends, min(38 1/3% × non-eligible dividends paid, NERDTOH at year-end) plus spillover from remaining ERDTOH up to any excess of 38 1/3% × non-eligible dividends over NERDTOH." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_129_1A, and_assoc]

end rule_DIV_129_1A

namespace rule_DIV_129_1B

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_129_1B.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_129_1B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "Minister" = true ∧
    x.premise "corporation's Part I return of income for the taxation year is filed within 3 years after the end of the year" = true ∧
    x.premise "notice of assessment for the year has been sent" = true ∧
    x.premise "corporation made a written application for the dividend refund within the period in which the Minister would be allowed (i) under subsection 152(4) (read without paragraph 152(4)(a)) to assess Part I tax for the year, or (ii) under subsection 152(4.31) to assess Part IV tax for the year where the Minister has assessed Part IV tax under subsection 152(4.31)" = true ∧
    x.defeats "152(4)" = false ∧
    x.performed "Where a corporation's Part I return is filed within 3 years after year-end, the Minister shall with all due dispatch make the dividend refund after sending the notice of assessment if the corporation applies in writing within the period within which the Minister would be allowed (i) under subsection 152(4) (read without reference to paragraph 152(4)(a)) to assess Part I tax for the year, or (ii) under subsection 152(4.31) to assess Part IV tax for the year if the Minister has assessed the corporation's Part IV tax for the year under subsection 152(4.31)." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_129_1B, and_assoc]

end rule_DIV_129_1B

namespace rule_DIV_129_1_1

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_129_1_1.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_129_1_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "private corporation computing dividend refund" = true ∧
    x.premise "taxation year of the particular corporation ends after 1977" = true ∧
    x.premise "(a) shareholder was a corporation that controlled (within the meaning of subsection 186(2)) the particular corporation at the time the dividend was paid" = true ∧
    x.premise "(b) shareholder was a bankrupt at any time during that taxation year of the particular corporation" = true ∧
    x.defeats "129(1)(a)" = false ∧
    x.performed "In determining a corporation's dividend refund for a post-1977 taxation year, no amount may be included under clause 129(1)(a)(i)(A), subclause (1)(a)(ii)(A)(I) or sub-subclause (1)(a)(ii)(B)(I)1 for a taxable dividend paid to a shareholder that was (a) a corporation controlling the payer (within s. 186(2)) when paid and (b) bankrupt at any time during the payer's taxation year." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_129_1_1, and_assoc]

end rule_DIV_129_1_1

namespace rule_DIV_129_1_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_129_1_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Where a dividend is paid on a share acquired (or substituted for a share acquired) in a transaction or series one of the main purposes of which was to enable the corporation to obtain a dividend refund, the dividend is deemed for subsection 129(1) not to be a taxable dividend." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_129_1_2, and_assoc]

end rule_DIV_129_1_2

namespace rule_DIV_129_2

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_129_2.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_129_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "Minister" = true ∧
    x.premise "corporation is otherwise entitled to a dividend refund under subsection 129(1)" = true ∧
    x.premise "corporation is liable or about to become liable to make any payment under the Act" = true ∧
    x.defeats "129(1)(a)" = false ∧
    x.defeats "129(1)(b)" = false ∧
    x.invoked "Instead of making a subsection 129(1) dividend refund, where the corporation is liable or about to become liable to make any payment under the Act, the Minister may apply the refundable amount to that other liability and notify the corporation." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_129_2, and_assoc]

end rule_DIV_129_2

namespace rule_DIV_129_2_1

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_129_2_1.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_129_2_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "Minister" = true ∧
    x.premise "dividend refund for a taxation year is paid to, or applied to a liability of, a corporation" = true ∧
    x.premise "interest-period start carve-out (paragraph (b)): the 30-day post-filing date applies unless the Part I return was filed on or before its filing-due date" = true ∧
    x.performed "Where a dividend refund is paid to or applied to a liability of a corporation, the Minister shall pay or apply interest at the prescribed rate from the later of (a) 120 days after year-end and (b) 30 days after the Part I return was filed under s. 150 (unless filed on or before the filing-due date), until payment or application." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_129_2_1, and_assoc]

end rule_DIV_129_2_1

namespace rule_DIV_129_2_2A

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_129_2_2A.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_129_2_2A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "corporation" = true ∧
    x.premise "Bilingual discrepancy (EN vs FR): EN para (a) subtracts 'the interest, if any, computed in respect of the amount ... determined ... to be the dividend refund', whereas FR compares interest paid against 'le montant ultérieurement établi comme étant le montant du remboursement' (the dividend refund itself rather than interest on it); encoding follows EN" = true ∧
    x.performed "Where interest was paid or applied under s. 129(2.1) and the dividend refund is subsequently determined to be lower: (a) the excess of interest paid or applied over the interest, if any, computed on the redetermined dividend refund is deemed an amount payable under Part I at the time of payment/application, and (b) the corporation shall pay prescribed-rate interest on that amount payable from that time to the day of payment." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_129_2_2A, and_assoc]

end rule_DIV_129_2_2A

namespace rule_DIV_129_2_2B

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_129_2_2B.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_129_2_2B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "Minister" = true ∧
    x.premise "interest was paid or applied under subsection 129(2.1) and the dividend refund is subsequently determined to be lower, creating an amount payable under paragraph 129(2.2)(a)" = true ∧
    x.premise "Divisions I and J apply only where the Minister makes an assessment in respect of the amount payable" = true ∧
    x.invoked "Where an amount payable arises under paragraph 129(2.2)(a), the Minister may at any time assess the corporation in respect of the amount payable, and Divisions I and J apply with necessary modifications as though the assessment had been made under section 152." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_129_2_2B, and_assoc]

end rule_DIV_129_2_2B

namespace rule_DIV_129_3_1

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_129_3_1.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_129_3_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "private corporation (non-CCPC) with pre-Nov 13, 1981 property" = true ∧
    x.premise "taxation year begins after November 12, 1981; corporation last became private on or before November 12, 1981 and was private (non-CCPC) throughout the year" = true ∧
    x.premise "Statutory drafting / spent-provision note (EN & FR): both EN ('paragraph 3(a)') and FR ('l'alinéa 3a)') contain a dangling cross-reference to former s. 129(3)(a), repealed by 2018, c. 12, s. 22, rendering the subsection spent" = true ∧
    x.defeats "129(3)(a)" = false ∧
    x.candidate "Transitional rule for a taxation year beginning after November 12, 1981 of a non-CCPC private corporation that last became private on or before November 12, 1981 and includes income from property (a) disposed of before November 13, 1981, (b) subject to a written disposition agreement entered before November 13, 1981, or (c) deemed disposed of under s. 44(2) after November 12, 1981 because of a para (b)-(d) 'proceeds of disposition' event (s. 54) occurring before November 13, 1981: applies 'paragraph 3(a)' as if the corporation were a CCPC throughout the year, capped at the amount attributable solely to that property." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_129_3_1, and_assoc]

end rule_DIV_129_3_1

namespace rule_DIV_129_4_AII

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_129_4_AII x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 129 (and Act-wide via s. 248(1)), 'aggregate investment income' of a corporation for a taxation year means the amount, if any, by which the total of (a) the excess of the eligible portion of its taxable capital gains over the eligible portion of its allowable capital losses plus paragraph 111(1)(b) net capital losses deducted, and (b) its income from property (excluding exempt income, s. 12(10.2) NISA amounts, deductible dividends, and s. 108(5)(a) deemed property income) exceeds its losses from property." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_129_4_AII, and_assoc]

end rule_DIV_129_4_AII

namespace rule_DIV_129_4_ELIG_PORTION

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_129_4_ELIG_PORTION x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 129, 'eligible portion' of a corporation's taxable capital gains or allowable capital losses is the portion from dispositions of property that (except for s. 89(1) designated property) cannot reasonably be regarded as having accrued while the property (or substituted property) belonged to a corporation other than a CCPC, substantive CCPC, investment corporation, mortgage investment corporation or mutual fund corporation." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_129_4_ELIG_PORTION, and_assoc]

end rule_DIV_129_4_ELIG_PORTION

namespace rule_DIV_129_4_ERDTOH

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_129_4_ERDTOH.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_129_4_ERDTOH x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "partIvErtdohTaxes = paragraph (a) total (subject to s. 129(4.2) loss allocation when s. 129(4.1) applies)" = true ∧
    x.premise "prevErtdoh = 0 unless the corporation was a private corporation at the end of its preceding taxation year" = true ∧
    x.premise "subparagraphs (a)(ii) and (a)(iii) apply proportionally 'to the extent that' ('dans la mesure où') the dividend caused a dividend refund from the payer's ERDTOH or transitional RDTOH; subparagraph (a)(iii) requires receipt in a taxation year of the particular corporation that began after 2018" = true ∧
    x.defeats "186(4)" = false ∧
    x.candidate "In section 129, 'eligible refundable dividend tax on hand' of a particular corporation at the end of a taxation year means the amount, if any, by which the total of (a) Part IV taxes payable for the year in respect of (i) eligible dividends received in the year from non-connected corporations (within s. 186(4), on the assumption that the other corporation is at that time a payer corporation), (ii) taxable dividends received in the year from connected corporations to the extent that such dividends caused a dividend refund to those corporations from their ERDTOH, and (iii) eligible dividends received by the particular corporation in a taxation year that began after 2018 from connected payer corporations to the extent that such dividends caused a dividend refund from the payer's RDTOH at the end of its first taxation year ending after 2018 and are not otherwise included in determining the particular corporation's ERDTOH, plus (b) prior-year-end ERDTOH (if private at prior year-end) exceeds (c) prior-year dividend refunds from ERDTOH under s. 129(1)(a)(i) and (1)(a)(ii)(B)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_129_4_ERDTOH, and_assoc]

end rule_DIV_129_4_ERDTOH

namespace rule_DIV_129_4_FII

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_129_4_FII.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_129_4_FII x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Bilingual note (EN vs FR): FR para (c) refers to 'l'alinéa a) des définitions de perte et revenu' (repealed by 2026, c. 3, s. 61), whereas EN refers to paragraph (a) of 'income or loss'" = true ∧
    x.defeats "129(4)" = false ∧
    x.defeats "111(1)(b)" = false ∧
    x.defeats "129(4)" = false ∧
    x.candidate "In section 129, 'foreign investment income' of a corporation for a taxation year is what its aggregate investment income would be if (a) every Canadian-source income, loss, capital gain or capital loss were nil, (b) no paragraph 111(1)(b) net capital loss were deducted, and (c) paragraph (a) of the definition 'income or loss' in s. 129(4) were disregarded." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_129_4_FII, and_assoc]

end rule_DIV_129_4_FII

namespace rule_DIV_129_4_INCOME_LOSS

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_129_4_INCOME_LOSS x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 129, 'income or loss' of a corporation from a source that is a property (a) includes income or loss from a specified investment business carried on in Canada (other than from a source outside Canada), and (b) excludes (i) income/loss from property incident or pertaining to an active business, (ii) income/loss from property used or held principally for gaining active business income, and (iii) FABI-elected s. 91(1)/(4) amounts under s. 93.4(2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_129_4_INCOME_LOSS, and_assoc]

end rule_DIV_129_4_INCOME_LOSS

namespace rule_DIV_129_4_NERDTOH

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_129_4_NERDTOH.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_129_4_NERDTOH x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "paragraph (a) component applies only if CCPC throughout the year or substantive CCPC at any time in the year (and excluded for subject corporations by s. 186(5)); set aii = taxableIncome = partITaxPayable = 0 when para (a) does not apply" = true ∧
    x.premise "30 2/3% = 92/300; 8% = 8/100; 100/(38 2/3) = 300/116" = true ∧
    x.premise "s126_2_grossed = s. 126(2) business FTC multiplied by the relevant factor for the year" = true ∧
    x.premise "prevNerdtoh = 0 unless private corporation at the end of the preceding taxation year" = true ∧
    x.candidate "In section 129, 'non-eligible refundable dividend tax on hand' of a corporation at year-end means the amount, if any, by which the total of: (a) if a CCPC throughout the year or a substantive CCPC at any time in the year, the least of (i) 30 2/3% of AII minus excess of s. 126(1) FTC over 8% of FII, (ii) 30 2/3% of excess of taxable income over (least of s. 125(1)(a)-(c) + (100/(38 2/3))×s. 126(1) FTC + relevant factor×s. 126(2) FTC), and (iii) Part I tax payable; (b) total Part IV tax minus ERDTOH para (a); and (c) prior-year-end NERDTOH (if private corp at prior year-end) exceeds (d) prior-year NERDTOH dividend refund under clause 129(1)(a)(ii)(A)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_129_4_NERDTOH, and_assoc]

end rule_DIV_129_4_NERDTOH

namespace rule_DIV_129_4_1

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_129_4_1.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_129_4_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a) particular corporation has an amount of tax payable for the year under Part IV" = true ∧
    x.premise "(b) particular corporation has claimed amounts under paragraph 186(1)(c) or (d) in respect of the year" = true ∧
    x.premise "(c) particular corporation would, in the absence of paragraphs 186(1)(c) and (d), have an amount determined at year-end under both paragraph (a) of 'eligible refundable dividend tax on hand' and paragraph (b) of 'non-eligible refundable dividend tax on hand' in subsection 129(4)" = true ∧
    x.defeats "186(1)" = false ∧
    x.candidate "Subsection 129(4.2) applies to a corporation's taxation year if (a) it has Part IV tax payable, (b) it claimed non-capital or farm losses under paragraph 186(1)(c) or (d), and (c) absent those loss claims it would have positive additions to both ERDTOH paragraph (a) and NERDTOH paragraph (b)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_129_4_1, and_assoc]

end rule_DIV_129_4_1

namespace rule_DIV_129_4_2

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_129_4_2.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_129_4_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "applies when all three conditions in s. 129(4.1) are met" = true ∧
    x.premise "both C = 38 1/3%(D + E) - (F + G) and A + B - C are floored at nil by s. 257 (no 'positive or negative' wording in EN or FR)" = true ∧
    x.candidate "Where subsection 129(4.1) applies, for ERDTOH paragraph (a) the Part IV tax attributable to ERDTOH is deemed to be A + B - C (floored at nil by s. 257), where A and B are gross Part IV taxes on eligible non-connected and ERDTOH-refund connected dividends, and C = 38 1/3%(D + E) - (F + G) (floored at nil by s. 257) so Part IV loss claims reduce NERDTOH-generating Part IV tax (F + G) first before reducing ERDTOH." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_129_4_2, and_assoc]

end rule_DIV_129_4_2

namespace rule_DIV_129_5A_I

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_129_5A_I x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "2019 transitional RDTOH split for a corporation that was a CCPC throughout its first taxation year to which ERDTOH applies (and preceding year, without a s. 89(11) election): its preceding-year-end ERDTOH is deemed to be the lesser of (A) prior RDTOH minus prior dividend refund, and (B) 38 1/3% × (prior GRIP minus net prior eligible dividends paid)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_129_5A_I, and_assoc]

end rule_DIV_129_5A_I

namespace rule_DIV_129_5A_II

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_129_5A_II.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_129_5A_II x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "applies to the corporation's first taxation year in respect of which the s. 129(4) ERDTOH definition applies" = true ∧
    x.premise "corporation is a CCPC throughout both that taxation year and its preceding taxation year" = true ∧
    x.premise "not a corporation in respect of which an election under subsection 89(11) applies to the taxation year or the preceding taxation year (otherwise s. 129(5)(b) governs)" = true ∧
    x.candidate "2019 transitional RDTOH split for a corporation that was a CCPC throughout its first taxation year to which ERDTOH applies and its preceding taxation year, with no s. 89(11) election applying in either year: its preceding-year-end NERDTOH is deemed to be A - B (floored at nil by s. 257), where A is the clause (a)(i)(A) net prior RDTOH and B is the clause (a)(i)(B) GRIP-derived amount 38 1/3% × (prior GRIP minus net prior eligible dividends paid)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_129_5A_II, and_assoc]

end rule_DIV_129_5A_II

namespace rule_DIV_129_5B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_129_5B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "2019 transitional RDTOH split in any case where paragraph 129(5)(a) does not apply: the corporation's preceding-year-end ERDTOH is deemed to be the clause (a)(i)(A) amount (preceding RDTOH minus preceding dividend refund, floored at nil by s. 257)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_129_5B, and_assoc]

end rule_DIV_129_5B

namespace rule_DIV_129_5_1

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_129_5_1.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_129_5_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "applies for the purpose of applying paragraph 87(2)(aa) in respect of a corporation" = true ∧
    x.premise "(a) corporation is a predecessor corporation (within subsection 87(1)) in respect of an amalgamation (within subsection 87(1))" = true ∧
    x.premise "(b) corporation has an amount of refundable dividend tax on hand at the end of its taxation year ending because of paragraph 87(2)(a)" = true ∧
    x.premise "(c) first taxation year of the new corporation (within subsection 87(1)) is a taxation year to which the definition 'eligible refundable dividend tax on hand' in subsection 129(4) applies" = true ∧
    x.defeats "129(5)(a)(i)" = false ∧
    x.defeats "129(5)(a)(ii)" = false ∧
    x.defeats "129(5)(b)" = false ∧
    x.candidate "Subsection 129(5) applies with necessary modifications for paragraph 87(2)(aa) to a predecessor corporation with RDTOH at the end of its pre-amalgamation taxation year where the amalgamated corporation's first year is subject to the ERDTOH regime." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_129_5_1, and_assoc]

end rule_DIV_129_5_1

namespace rule_DIV_129_6A

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_129_6A.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_129_6A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "recipient corporation associated with payer" = true ∧
    x.premise "recipient corporation was associated with the payer corporation in a particular taxation year commencing after 1972" = true ∧
    x.premise "particular amount paid or payable by the associated corporation would otherwise be included in computing the recipient corporation's Canadian-source property income for the particular year" = true ∧
    x.premise "extent limit (subparagraph (a)(ii)): outlay or expense deduction is disallowed only to the extent that it may reasonably be regarded as made or incurred by the recipient corporation for the purpose of gaining or producing the deductible portion" = true ∧
    x.defeats "129(4)" = false ∧
    x.performed "Where an amount paid or payable by an associated corporation with which the recipient corporation was associated in a particular taxation year commencing after 1972 would otherwise be Canadian-source property income of the recipient corporation, for subsection 129(4): (i) no portion deductible in computing the associated corporation's active business income in Canada shall be included in the recipient's property income, and (ii) no deduction shall be made in respect of any outlay or expense to the extent that it may reasonably be regarded as having been made or incurred by the recipient corporation for the purpose of gaining or producing the deductible portion." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_129_6A, and_assoc]

end rule_DIV_129_6A

namespace rule_DIV_129_6B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_129_6B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For subsection 129(6) and section 125, (i) the deductible portion paid or payable by the associated corporation is deemed to be income of the recipient corporation from an active business carried on by it in Canada, and (ii) any related outlay or expense is deemed incurred to gain or produce that active business income." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_129_6B, and_assoc]

end rule_DIV_129_6B

namespace rule_DIV_129_7

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_129_7 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "89(1)" = false ∧
    x.candidate "For section 129, 'taxable dividend' does not include a capital gains dividend within the meaning assigned by subsection 131(1)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_129_7, and_assoc]

end rule_DIV_129_7

namespace rule_DIV_129_8

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_129_8 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Expressions used in section 129 and not otherwise defined for section 129 have the same meanings as in section 125 (encoded in ita-corp-basics)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_129_8, and_assoc]

end rule_DIV_129_8

namespace rule_DIV_186_1

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_186_1.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_186_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "private corporation or subject corporation" = true ∧
    x.premise "38 1/3% = 115/300 (matches s. 129(1)(a) dividend refund rate identically)" = true ∧
    x.premise "connectedDivShare = dividend received from connected payer / payer's total taxable dividends paid in that year while private or subject (single-payer instance; s. 186(1)(b) sums across all connected payers)" = true ∧
    x.premise "subject to s. 186(1.1) Part IV.1 reduction, s. 186.1 exempt corporations, and s. 186.2 exempt dividends" = true ∧
    x.defeats "111(3)(a)(ii)" = false ∧
    x.defeats "111(1)" = false ∧
    x.performed "Every corporation that is at any time in a taxation year a private corporation or subject corporation shall, on or before its balance-due day, pay Part IV tax equal to the amount, if any, by which the total of (a) 38 1/3% of all assessable dividends received from non-connected corporations and (b) for each assessable dividend from a connected private or subject payer corporation, its pro-rata share (dividend / payer's total taxable dividends paid while private or subject) of the payer's s. 129(1)(a) dividend refund exceeds 38 1/3% of (c) current-year non-capital and farm losses claimed plus (d) 20-year carryforward / 3-year carryback non-capital and farm losses claimed, not exceeding what would have been deductible under s. 111 if subparagraph 111(3)(a)(ii) were read without 'the particular taxation year and' and if the corporation had sufficient income for the year." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_186_1, and_assoc]

end rule_DIV_186_1

namespace rule_DIV_186_1_1

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_186_1_1.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_186_1_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "computational tax-relief rule: formula computes the Part IV tax reduction to be subtracted from DIV-186-1 (s. 186(1))" = true ∧
    x.candidate "Notwithstanding subsection 186(1), where Part IV.1 tax was payable by a corporation on an assessable dividend, its Part IV tax otherwise payable under s. 186(1) shall be reduced by (a) 10% of the assessable dividend (for paragraph 186(1)(a) non-connected dividends) and (b) 30% of the paragraph 186(1)(b) connected amount." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_186_1_1, and_assoc]

end rule_DIV_186_1_1

namespace rule_DIV_186_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_186_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For Part IV (other than the definition 'subject corporation'), one corporation is controlled by another corporation if more than 50% of its issued share capital (having full voting rights under all circumstances) belongs to the other corporation, to non-arm's-length persons, or to both combined." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_186_2, and_assoc]

end rule_DIV_186_2

namespace rule_DIV_186_3_ASSESSABLE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_186_3_ASSESSABLE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In Part IV, 'assessable dividend' means an amount received by a corporation at a time when it is a private corporation or subject corporation as, on account of, or in lieu/satisfaction of a taxable dividend of a corporation, to the extent deductible under section 112, paragraph 113(1)(a), (a.1), (b) or (d), or subsection 113(2) in computing the recipient's taxable income." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_186_3_ASSESSABLE, and_assoc]

end rule_DIV_186_3_ASSESSABLE

namespace rule_DIV_186_3_SUBJECT

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_186_3_SUBJECT x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In Part IV, 'subject corporation' means a corporation (other than a private corporation) resident in Canada and controlled, whether by reason of a beneficial interest in one or more trusts or otherwise, by or for the benefit of an individual (other than a trust) or a related group of individuals (other than trusts)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_186_3_SUBJECT, and_assoc]

end rule_DIV_186_3_SUBJECT

namespace rule_DIV_186_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_186_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For Part IV, a payer corporation is connected with a particular corporation at a particular time if (a) the payer is controlled (otherwise than via a s. 251(5)(b) right) by the particular corporation at that time, or (b) the particular corporation owned at that time both (i) >10% of the issued voting shares (full voting rights in all circumstances) of the payer and (ii) shares of the payer having FMV >10% of the FMV of all issued shares of the payer." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_186_4, and_assoc]

end rule_DIV_186_4

namespace rule_DIV_186_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_186_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "129(4)" = false ∧
    x.candidate "A corporation that is a subject corporation at any time in a taxation year is deemed for paragraph 87(2)(aa) and section 129 to be a private corporation at that time, except that its NERDTOH under subsection 129(4) at year-end is determined without reference to paragraph (a) of that definition (so a subject corporation recovers Part IV tax via dividend refunds without generating CCPC refundable investment tax)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_186_5, and_assoc]

end rule_DIV_186_5

namespace rule_DIV_186_6

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_186_6.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_186_6 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "paragraph (a) deeming covers all amounts received as, on account or in lieu of payment of, or in satisfaction of, taxable dividends and applies in the member's fiscal period or taxation year in which the partnership's fiscal period ends (preserving tiered partnerships)" = true ∧
    x.premise "paragraph (b) deemed ownership applies at any time to the proportion of the number of shares of each class held by the partnership at that time based on dividends received in its fiscal period that includes that time" = true ∧
    x.candidate "For Part IV: (a) all amounts received in a fiscal period by a partnership as, on account or in lieu of payment of, or in satisfaction of, taxable dividends are deemed received by each member to the extent of that member's share thereof in the member's fiscal period or taxation year in which the partnership's fiscal period ends; and (b) each member is deemed to own at any time that proportion of the number of the shares of each class of the capital stock of a corporation that are property of the partnership at that time that the member's share of all dividends received on those shares by the partnership in its fiscal period that includes that time is of the total of all those dividends." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_186_6, and_assoc]

end rule_DIV_186_6

namespace rule_DIV_186_7

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_186_7 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For greater certainty, whenever a provision of the Act or Regulations states that 'connected' has the meaning in subsection 186(4), its meaning is determined taking into account subsection 186(2) unless expressly stated otherwise." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_186_7, and_assoc]

end rule_DIV_186_7

namespace rule_DIV_186_1_EXEMPT

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_186_1_EXEMPT.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_186_1_EXEMPT x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "exempt corporation" = true ∧
    x.premise "(a) corporation was a bankrupt at any time in the taxation year; OR" = true ∧
    x.premise "(b) corporation was throughout the taxation year (i) a bank, (ii) a corporation licensed or otherwise authorized under Canadian or provincial law to carry on in Canada the business of offering to the public its services as a trustee, (iii) an insurance corporation, (iv) a prescribed labour-sponsored venture capital corporation, (v) a prescribed investment contract corporation, (vi) a non-resident-owned investment corporation, or (vii) a registered securities dealer that was throughout the year a member or participating organization of a designated stock exchange in Canada" = true ∧
    x.defeats "186(1)" = false ∧
    x.candidate "No tax is payable under Part IV for a taxation year by a corporation (a) that was a bankrupt at any time in the year, or (b) that was throughout the year a bank, a corporation licensed or otherwise authorized under Canadian or provincial law to carry on in Canada the business of offering to the public its services as a trustee, an insurance corporation, a prescribed LSVCC, a prescribed investment contract corporation, an NRO investment corporation, or a registered securities dealer member/participating organization of a Canadian designated stock exchange." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_186_1_EXEMPT, and_assoc]

end rule_DIV_186_1_EXEMPT

namespace rule_DIV_186_2_EXEMPT

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_186_2_EXEMPT x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For subsection 186(1), dividends received in a taxation year by a corporation that was throughout the year a prescribed venture capital corporation from a prescribed qualifying corporation are deemed not to be taxable dividends." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_186_2_EXEMPT, and_assoc]

end rule_DIV_186_2_EXEMPT

namespace rule_DIV_187_1

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_187_1.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_187_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "corporation liable for Part IV tax" = true ∧
    x.premise "corporation is liable to pay tax under Part IV for the taxation year in respect of a dividend received by it in the year" = true ∧
    x.premise "deadline: return must be filed on or before the day on or before which the corporation is required to file its Part I return of income for the year" = true ∧
    x.performed "Every corporation liable to pay Part IV tax for a taxation year on a dividend received in the year shall file a Part IV return in prescribed form on or before its Part I return filing-due date." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_187_1, and_assoc]

end rule_DIV_187_1

namespace rule_DIV_187_2

abbrev CaseFacts := Findings (ItaDivCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.DividendsIntegration.rule_DIV_187_2.itaDivCond.any (evalItaDivCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_187_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "corporation failing to pay Part IV tax on time" = true ∧
    x.premise "corporation is liable to pay tax under Part IV" = true ∧
    x.premise "corporation failed to pay all or any part of that tax on or before the day on or before which the tax was required to be paid" = true ∧
    x.performed "Where a corporation liable for Part IV tax fails to pay all or part on or before the required payment day, it shall pay interest to the Receiver General at the prescribed rate from the required day to the day of payment." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_187_2, and_assoc]

end rule_DIV_187_2

namespace rule_DIV_187_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.DividendsIntegration.rule_DIV_187_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Sections 151, 152, 158 and 159, subsections 161(7) and (11), sections 162 to 167 and Division J of Part I apply to Part IV with such modifications as the circumstances require." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.DividendsIntegration.rule_DIV_187_3, and_assoc]

end rule_DIV_187_3

end CaLaw.Semantics.NextOtherDividendsIntegration
