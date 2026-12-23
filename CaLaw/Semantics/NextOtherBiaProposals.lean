import CaLaw.Rules.BiaProposals
import CaLaw.Semantics.NextOther

namespace CaLaw.Semantics.NextOtherBiaProposals
open CaLaw.Semantics.NextOther CaLaw.Rules
set_option maxRecDepth 8192
set_option maxHeartbeats 1000000

namespace rule_BIA_50_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_50_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an insolvent person, a receiver, a liquidator, a bankrupt or a trustee of a bankrupt's estate" = true ∧
    x.premise "The maker is one of the five listed persons" = true ∧
    x.premise "A receiver may make a proposal only in relation to an insolvent person" = true ∧
    x.defeats "50(1.1)" = false ∧
    x.invoked "Subject to 50(1.1), a proposal may be made by (a) an insolvent person; (b) a receiver within the meaning of s. 243(2), but only in relation to an insolvent person; (c) a liquidator of an insolvent person's property; (d) a bankrupt; and (e) a trustee of the estate of a bankrupt." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_50_1, and_assoc]

end rule_BIA_50_1

namespace rule_BIA_50_1_1_bar

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_50_1_1_bar x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a debtor" = true ∧
    x.premise "A consumer proposal has been filed for the debtor" = true ∧
    x.premise "The administrator under that consumer proposal has not been discharged" = true ∧
    x.performed "A Division I proposal may not be made for a debtor against whom a consumer proposal has been filed under Division II until the administrator under the consumer proposal has been discharged." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_50_1_1_bar, and_assoc]

end rule_BIA_50_1_1_bar

namespace rule_BIA_50_1_2_to_whom

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_50_1_2_to_whom x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the person making the proposal" = true ∧
    x.defeats "50(1.3)" = false ∧
    x.performed "A proposal must be made to the creditors generally, as a mass or in classes as the proposal provides, and may also be made to secured creditors for any class or classes of secured claim, subject to 50(1.3)." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_50_1_2_to_whom, and_assoc]

end rule_BIA_50_1_2_to_whom

namespace rule_BIA_50_1_3_class

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_50_1_3_class x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the person making the proposal" = true ∧
    x.premise "The proposal is made to at least one secured creditor of the class" = true ∧
    x.performed "Where a proposal is made to one or more secured creditors for secured claims of a particular class, it must be made to all secured creditors for secured claims of that class." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_50_1_3_class, and_assoc]

end rule_BIA_50_1_3_class

namespace rule_BIA_50_1_4_classes

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_50_1_4_classes x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the person making the proposal" = true ∧
    x.premise "The creditors' interests or rights are sufficiently similar to give them a commonality of interest" = true ∧
    x.invoked "Secured claims may be put in the same class if the creditors' interests or rights are sufficiently similar to give them a commonality of interest, taking into account (a) the nature of the debts; (b) the nature and rank of the security; (c) the remedies available without the proposal and how far the creditors would recover by them; (d) the treatment of the claims under the proposal and how far they would be paid; and (e) further prescribed criteria consistent with (a) to (d). What is prescribed (General Rules) is not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_50_1_4_classes, and_assoc]

end rule_BIA_50_1_4_classes

namespace rule_BIA_50_1_5_court

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_50_1_5_court x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the court" = true ∧
    x.premise "An application is made after a notice of intention or a proposal is filed" = true ∧
    x.invoked "On application at any time after a notice of intention or a proposal is filed, the court may determine, in accordance with 50(1.4), the classes of secured claims appropriate to a proposal and the class into which any particular secured claim falls." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_50_1_5_court, and_assoc]

end rule_BIA_50_1_5_court

namespace rule_BIA_50_1_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_50_1_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a creditor" = true ∧
    x.premise "The proposal is made to the creditors generally" = true ∧
    x.defeats "50.1" = false ∧
    x.defeats "124" = false ∧
    x.invoked "Subject to s. 50.1 for included secured creditors, any creditor may respond to the proposal as made to the creditors generally by filing a proof of claim with the trustee in the manner of ss. 124 to 126 (unsecured creditors) or ss. 124 to 134 (secured creditors). Sections 124 to 134 are encoded by block bia-claims-priorities." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_50_1_6, and_assoc]

end rule_BIA_50_1_6

namespace rule_BIA_50_1_7

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_50_1_7 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The secured creditor filed a proof of claim under 50(1.6)" = true ∧
    x.candidate "From 50(1.7) on in Division I, a reference to an unsecured creditor includes a secured creditor who has filed a proof of claim under 50(1.6), and a reference to an unsecured claim includes that creditor's claim." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_50_1_7, and_assoc]

end rule_BIA_50_1_7

namespace rule_BIA_50_1_8

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_50_1_8 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The question is not the acceptance or refusal of the proposal" = true ∧
    x.candidate "Every question on a proposal, except accepting or refusing it, is decided by ordinary resolution of the creditors to whom the proposal was made." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_50_1_8, and_assoc]

end rule_BIA_50_1_8

namespace rule_BIA_50_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_50_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the person making the proposal" = true ∧
    x.defeats "50.4" = false ∧
    x.performed "Subject to s. 50.4, proceedings for a proposal begin, for an insolvent person, by filing with a licensed trustee and, for a bankrupt, by filing with the trustee of the estate: (a) a written copy of the proposal setting out its terms and the particulars of any securities or sureties proposed, signed by the person making it and any proposed sureties; and (b) the prescribed statement of affairs. What is prescribed (General Rules) is not encoded." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_50_2, and_assoc]

end rule_BIA_50_2

namespace rule_BIA_50_2_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_50_2_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.premise "At the time the proposal is filed under s. 62(1)" = true ∧
    x.performed "When the proposal is filed under s. 62(1), the trustee must also file copies of the 50(2) documents with the official receiver in the debtor's locality." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_50_2_1, and_assoc]

end rule_BIA_50_2_1

namespace rule_BIA_50_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_50_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the inspectors" = true ∧
    x.premise "The proposal is made in respect of a bankrupt" = true ∧
    x.performed "A proposal made for a bankrupt must be approved by the inspectors before any further action is taken on it." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_50_3, and_assoc]

end rule_BIA_50_3

namespace rule_BIA_50_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_50_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the person making the proposal" = true ∧
    x.premise "The creditors and the court have not yet decided" = true ∧
    x.performed "No proposal, and no security, guarantee or suretyship tendered with it, may be withdrawn pending the decision of the creditors and the court." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_50_4, and_assoc]

end rule_BIA_50_4

namespace rule_BIA_50_4_1_assign

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_50_4_1_assign x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an insolvent person" = true ∧
    x.invoked "Subsection 50(4) does not prevent an insolvent person who has made a proposal from later making an assignment." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_50_4_1_assign, and_assoc]

end rule_BIA_50_4_1_assign

namespace rule_BIA_50_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_50_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.performed "The trustee must appraise and investigate the debtor's affairs and property well enough to estimate with reasonable accuracy the debtor's financial situation and the cause of its difficulties or insolvency, and report the result to the meeting of creditors." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_50_5, and_assoc]

end rule_BIA_50_5

namespace rule_BIA_50_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_50_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.premise "The proposal is in respect of an insolvent person" = true ∧
    x.performed "When filing a proposal under s. 62(1) for an insolvent person, the trustee must file with it (a) a cash-flow statement (or a revised one if one was filed under 50.4(2)) projecting cash flow at least monthly, prepared by the person making the proposal, reviewed for reasonableness and signed by the trustee and that person; (b) the trustee's report on its reasonableness; and (c) a report of the prescribed representations by the person making the proposal. What is prescribed (General Rules) is not encoded." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_50_6, and_assoc]

end rule_BIA_50_6

namespace rule_BIA_50_7

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_50_7 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a creditor" = true ∧
    x.defeats "50(8)" = false ∧
    x.invoked "Subject to 50(8), any creditor may obtain a copy of the cash-flow statement on request to the trustee." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_50_7, and_assoc]

end rule_BIA_50_7

namespace rule_BIA_50_8

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_50_8 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the court" = true ∧
    x.premise "Release would unduly prejudice the insolvent person" = true ∧
    x.premise "Non-release would not unduly prejudice the creditor or creditors in question" = true ∧
    x.invoked "The court may order that all or part of a cash-flow statement not be released to some or all creditors under 50(7) if satisfied that (a) release would unduly prejudice the insolvent person and (b) non-release would not unduly prejudice those creditors." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_50_8, and_assoc]

end rule_BIA_50_8

namespace rule_BIA_50_9

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_50_9 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.premise "The trustee acts in good faith" = true ∧
    x.premise "The trustee takes reasonable care in the review" = true ∧
    x.candidate "A trustee who acts in good faith and takes reasonable care in reviewing the cash-flow statement is not liable for loss or damage to anyone from reliance on it." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_50_9, and_assoc]

end rule_BIA_50_9

namespace rule_BIA_50_10

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_50_10 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.premise "From the filing of the proposal until court approval or bankruptcy" = true ∧
    x.premise "The report under (b) is sent at least 10 days before the meeting" = true ∧
    x.defeats "47.1(2)(a)" = false ∧
    x.performed "Subject to any court direction under s. 47.1(2)(a), the trustee under a proposal for an insolvent person must have access to and examine the person's property, premises, books and records as needed to monitor its affairs, from the filing of the proposal until court approval or bankruptcy, and must (a) report to the official receiver without delay on a material adverse change in projected cash flow or financial circumstances, and to the court when ordered; (a.1) report the change to the creditors without delay; and (b) send creditors and the official receiver, at least 10 days before the s. 51(1) meeting, a report on the person's affairs including its opinion on the reasonableness of any decision to exclude ss. 95 to 101 from the proposal. What is prescribed (General Rules) is not encoded." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_50_10, and_assoc]

end rule_BIA_50_10

namespace rule_BIA_50_11

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_50_11 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an interim receiver and the trustee" = true ∧
    x.premise "An interim receiver has been directed under s. 47.1(2) to act in substitution for the trustee" = true ∧
    x.performed "An interim receiver directed under s. 47.1(2) to carry out the 50(10) duties instead of the trustee must deliver its report to the trustee at least 15 days before the s. 51(1) meeting, and the trustee must send it to the creditors and the official receiver at least 10 days before the meeting. What is prescribed (General Rules) is not encoded." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_50_11, and_assoc]

end rule_BIA_50_11

namespace rule_BIA_50_12

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_50_12 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the court" = true ∧
    x.premise "The application is made before the meeting of creditors" = true ∧
    x.premise "Any one of grounds (a), (b) or (c) is established" = true ∧
    x.invoked "On application by the trustee, an interim receiver appointed under s. 47.1 or a creditor, at any time before the meeting of creditors, the court may declare the proposal deemed refused by the creditors if satisfied that (a) the debtor has not acted, or is not acting, in good faith and with due diligence; (b) the proposal will not likely be accepted; or (c) the creditors as a whole would be materially prejudiced if the application were rejected." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_50_12, and_assoc]

end rule_BIA_50_12

namespace rule_BIA_50_12_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_50_12_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The court has made a 50(12) declaration" = true ∧
    x.defeats "57" = false ∧
    x.defeats "57(b)" = false ∧
    x.defeats "57(b.1)" = false ∧
    x.defeats "57(c)" = false ∧
    x.candidate "If the court declares the proposal deemed refused, s. 57(a) to (c) apply: the insolvent person is deemed to have made an assignment, with the trustee's report, the certificate of assignment and the meeting of creditors that follow." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_50_12_1, and_assoc]

end rule_BIA_50_12_1

namespace rule_BIA_50_13

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_50_13 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a corporation making a proposal" = true ∧
    x.premise "The proposal is made in respect of a corporation" = true ∧
    x.premise "The claims arose before the commencement of proceedings under the Act" = true ∧
    x.premise "The directors are by law liable as directors for the obligations" = true ∧
    x.invoked "A proposal for a corporation may provide for compromising claims against its directors that arose before proceedings under the Act began and relate to obligations of the corporation for which the directors are liable in law as directors." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_50_13, and_assoc]

end rule_BIA_50_13

namespace rule_BIA_50_14

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_50_14 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a corporation making a proposal" = true ∧
    x.defeats "50(13)" = false ∧
    x.performed "A compromise of claims against directors may not include claims that (a) relate to creditors' contractual rights under contracts with directors; or (b) rest on allegations of misrepresentation by directors to creditors or of wrongful or oppressive conduct by directors." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_50_14, and_assoc]

end rule_BIA_50_14

namespace rule_BIA_50_15

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_50_15 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the court" = true ∧
    x.premise "The compromise would not be just and equitable in the circumstances" = true ∧
    x.invoked "The court may declare that a claim against directors is not to be compromised if satisfied the compromise would not be just and equitable in the circumstances." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_50_15, and_assoc]

end rule_BIA_50_15

namespace rule_BIA_50_16

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_50_16 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The claims against directors are compromised under the proposal" = true ∧
    x.defeats "62(2)" = false ∧
    x.defeats "122" = false ∧
    x.candidate "Section 62(2) and s. 122 apply, with the necessary modifications, to claims against directors compromised under a corporate debtor's proposal. Section 122 is encoded by block bia-claims-priorities." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_50_16, and_assoc]

end rule_BIA_50_16

namespace rule_BIA_50_17

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_50_17 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the court" = true ∧
    x.premise "An application is made after the proposal is filed" = true ∧
    x.invoked "On application at any time after a proposal is filed, the court may determine the classes of claims against directors and the class into which a particular claimant's claim falls." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_50_17, and_assoc]

end rule_BIA_50_17

namespace rule_BIA_50_18

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_50_18 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "All of the directors have resigned or been removed without replacement" = true ∧
    x.candidate "Where all the directors have resigned or been removed by the shareholders without replacement, any person who manages or supervises the management of the corporation's business and affairs is deemed a director for s. 50." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_50_18, and_assoc]

end rule_BIA_50_18

namespace rule_BIA_50_1_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_50_1_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a secured creditor" = true ∧
    x.premise "The proposal was made to the secured creditor for that secured claim" = true ∧
    x.defeats "50.1(2)" = false ∧
    x.defeats "50.1(3)" = false ∧
    x.defeats "50.1(4)" = false ∧
    x.defeats "sections 124 to 126" = false ∧
    x.invoked "Subject to 50.1(2) to (4), a secured creditor to whom a proposal was made for a particular secured claim may respond by filing a proof of secured claim with the trustee in the prescribed form and may vote on all questions on the proposal for that entire claim; ss. 124 to 126 apply with the necessary modifications. What is prescribed (General Rules) is not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_50_1_1, and_assoc]

end rule_BIA_50_1_1

namespace rule_BIA_50_1_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_50_1_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a secured creditor" = true ∧
    x.premise "The proposal includes a proposed assessed value of the security" = true ∧
    x.invoked "Where the proposal to a secured creditor includes a proposed assessed value of the security, the creditor may file a proof of secured claim and vote as a secured creditor on all questions for the lesser of (a) the amount of the claim and (b) the proposed assessed value." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_50_1_2, and_assoc]

end rule_BIA_50_1_2

namespace rule_BIA_50_1_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_50_1_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a secured creditor" = true ∧
    x.premise "The proposed assessed value is less than the amount of the claim" = true ∧
    x.invoked "Where the proposed assessed value is less than the claim, the secured creditor may file a proof of claim and vote as an unsecured creditor on all questions for the difference between the claim and the proposed assessed value." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_50_1_3, and_assoc]

end rule_BIA_50_1_3

namespace rule_BIA_50_1_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_50_1_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a secured creditor and the court" = true ∧
    x.premise "The application is made within 15 days after the proposal is sent to the creditors" = true ∧
    x.invoked "A secured creditor dissatisfied with the proposed assessed value may apply to the court, within 15 days after the proposal is sent to the creditors, to revise it; the court may revise it, and the revised value then applies for Part III." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_50_1_4, and_assoc]

end rule_BIA_50_1_4

namespace rule_BIA_50_1_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_50_1_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "No secured creditor of the class files a proof of secured claim at or before the meeting" = true ∧
    x.candidate "Where no secured creditor with a secured claim of a particular class files a proof of secured claim at or before the meeting of creditors, the secured creditors of that class are deemed to have voted to refuse the proposal." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_50_1_5, and_assoc]

end rule_BIA_50_1_5

namespace rule_BIA_50_2_excluded

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_50_2_excluded x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a secured creditor" = true ∧
    x.premise "The proposal was not made to the creditor for that secured claim" = true ∧
    x.performed "A secured creditor to whom a proposal has not been made for a particular secured claim may not file a proof of secured claim for that claim." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_50_2_excluded, and_assoc]

end rule_BIA_50_2_excluded

namespace rule_BIA_50_3_bankruptcy

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_50_3_bankruptcy x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The insolvent person made a proposal to one or more secured creditors" = true ∧
    x.premise "The insolvent person becomes bankrupt" = true ∧
    x.defeats "sections 112 and 127 to 134" = false ∧
    x.candidate "On the bankruptcy of an insolvent person who made a proposal to secured creditors, any proof of secured claim filed under s. 50.1 ceases to be valid or effective, and ss. 112 and 127 to 134 apply to a proof of claim filed by any secured creditor in the bankruptcy. Those sections are encoded by block bia-claims-priorities." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_50_3_bankruptcy, and_assoc]

end rule_BIA_50_3_bankruptcy

namespace rule_BIA_50_4_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_50_4_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an insolvent person" = true ∧
    x.premise "Before a copy of a proposal is filed with a licensed trustee" = true ∧
    x.premise "The creditor list covers claims of $250 or more" = true ∧
    x.invoked "Before filing a proposal with a licensed trustee, an insolvent person may file a notice of intention in the prescribed form with the official receiver in its locality, stating (a) its intention to make a proposal, (b) the name and address of the licensed trustee who has consented in writing to act, and (c) the names of creditors with claims of $250 or more and the amounts, as known or shown by its books, with a copy of the trustee's consent attached. What is prescribed (General Rules) is not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_50_4_1, and_assoc]

end rule_BIA_50_4_1

namespace rule_BIA_50_4_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_50_4_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an insolvent person" = true ∧
    x.premise "Within 10 days after filing the notice of intention" = true ∧
    x.performed "Within 10 days after filing a notice of intention, the insolvent person must file with the official receiver (a) a cash-flow statement projecting cash flow at least monthly, prepared by it, reviewed for reasonableness by the trustee and signed by both; (b) the trustee's report on its reasonableness; and (c) a report of its prescribed representations on the statement's preparation. What is prescribed (General Rules) is not encoded." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_50_4_2, and_assoc]

end rule_BIA_50_4_2

namespace rule_BIA_50_4_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_50_4_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a creditor" = true ∧
    x.defeats "50.4(4)" = false ∧
    x.invoked "Subject to 50.4(4), any creditor may obtain a copy of the cash-flow statement on request to the trustee." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_50_4_3, and_assoc]

end rule_BIA_50_4_3

namespace rule_BIA_50_4_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_50_4_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the court" = true ∧
    x.premise "Release would unduly prejudice the insolvent person" = true ∧
    x.premise "Non-release would not unduly prejudice the creditor or creditors in question" = true ∧
    x.invoked "The court may order that all or part of the cash-flow statement not be released to some or all creditors if satisfied that (a) release would unduly prejudice the insolvent person and (b) non-release would not unduly prejudice those creditors." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_50_4_4, and_assoc]

end rule_BIA_50_4_4

namespace rule_BIA_50_4_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_50_4_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.premise "The trustee acts in good faith" = true ∧
    x.premise "The trustee takes reasonable care in the review" = true ∧
    x.candidate "A trustee who acts in good faith and takes reasonable care in reviewing the cash-flow statement is not liable for loss or damage to anyone from reliance on it." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_50_4_5, and_assoc]

end rule_BIA_50_4_5

namespace rule_BIA_50_4_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_50_4_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.premise "Within 5 days after the notice of intention is filed" = true ∧
    x.performed "Within 5 days after a notice of intention is filed, the trustee named in it must send every known creditor a copy of the notice with all the information in 50.4(1)(a) to (c). What is prescribed (General Rules) is not encoded." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_50_4_6, and_assoc]

end rule_BIA_50_4_6

namespace rule_BIA_50_4_7

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_50_4_7 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.premise "From the filing of the notice of intention until a proposal is filed or the person becomes bankrupt" = true ∧
    x.defeats "47.1(2)(a)" = false ∧
    x.performed "Subject to any court direction under s. 47.1(2)(a), the trustee under a notice of intention (a) must have access to and examine the insolvent person's property, premises, books and records as needed to monitor its affairs, from the notice until a proposal is filed or bankruptcy; (b) must report to the official receiver without delay on a material adverse change, and to the court at or before the hearing of any 50.4(9) application and when ordered; and (c) must report the change to the creditors without delay. What is prescribed (General Rules) is not encoded." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_50_4_7, and_assoc]

end rule_BIA_50_4_7

namespace rule_BIA_50_4_8

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_50_4_8 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The insolvent person fails to comply with 50.4(2), or no proposal is filed within 30 days or the extension" = true ∧
    x.candidate "If the insolvent person does not comply with 50.4(2), or the trustee does not file a proposal with the official receiver under s. 62(1) within 30 days after the notice of intention was filed (or any extension under 50.4(9)), the insolvent person is deemed to have made an assignment on the expiry of that period or extension." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_50_4_8, and_assoc]

end rule_BIA_50_4_8

namespace rule_BIA_50_4_8_b

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_50_4_8_b x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.premise "The insolvent person is deemed to have made an assignment under 50.4(8)" = true ∧
    x.performed "On a deemed assignment under 50.4(8), the trustee must without delay file with the official receiver a report of the deemed assignment in the prescribed form. What is prescribed (General Rules) is not encoded." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_50_4_8_b, and_assoc]

end rule_BIA_50_4_8_b

namespace rule_BIA_50_4_8_b_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_50_4_8_b_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the official receiver" = true ∧
    x.premise "The insolvent person is deemed to have made an assignment under 50.4(8)" = true ∧
    x.performed "The official receiver must issue a certificate of assignment in the prescribed form, which has the same effect for the purposes of the Act as an assignment filed under s. 49. What is prescribed (General Rules) is not encoded." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_50_4_8_b_1, and_assoc]

end rule_BIA_50_4_8_b_1

namespace rule_BIA_50_4_8_c

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_50_4_8_c x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.premise "Within 5 days after the certificate of assignment is issued" = true ∧
    x.performed "Within 5 days after the certificate is issued, the trustee must send notice of the meeting of creditors under s. 102 (encoded by block bia-claims-priorities), at which the creditors may by ordinary resolution, despite s. 14, affirm the trustee's appointment or appoint another licensed trustee." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_50_4_8_c, and_assoc]

end rule_BIA_50_4_8_c

namespace rule_BIA_50_4_9

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_50_4_9 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the court" = true ∧
    x.premise "The application is made before the current period expires" = true ∧
    x.premise "The person has acted, and is acting, in good faith and with due diligence" = true ∧
    x.premise "The person would likely be able to make a viable proposal with the extension" = true ∧
    x.premise "No creditor would be materially prejudiced by the extension" = true ∧
    x.invoked "Before the 30-day period or any extension expires, the insolvent person may apply for an extension, and the court, on notice to interested persons it directs, may grant extensions of at most 45 days each and at most five months in total after the 30-day period, if satisfied on each application that (a) the person has acted, and is acting, in good faith and with due diligence; (b) the person would likely be able to make a viable proposal if the extension were granted; and (c) no creditor would be materially prejudiced by it." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_50_4_9, and_assoc]

end rule_BIA_50_4_9

namespace rule_BIA_50_4_10

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_50_4_10 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the court" = true ∧
    x.defeats "187(11)" = false ∧
    x.performed "Section 187(11), the court's general power to extend time, does not apply to the time limits in 50.4(9)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_50_4_10, and_assoc]

end rule_BIA_50_4_10

namespace rule_BIA_50_4_11

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_50_4_11 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the court" = true ∧
    x.premise "Any one of grounds (a) to (d) is established" = true ∧
    x.defeats "50.4(8)" = false ∧
    x.defeats "50.4(8)(b)" = false ∧
    x.defeats "50.4(8)(b.1)" = false ∧
    x.defeats "50.4(8)(c)" = false ∧
    x.invoked "On application by the trustee, an interim receiver appointed under s. 47.1, or a creditor, the court may declare the 30-day period or any extension terminated early if satisfied that (a) the insolvent person has not acted, or is not acting, in good faith and with due diligence; (b) it will not likely be able to make a viable proposal before the period ends; (c) it will not likely be able to make a proposal the creditors will accept before then; or (d) the creditors as a whole would be materially prejudiced if the application were rejected. On such a declaration, 50.4(8)(a) to (c) apply as if the period had expired." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_50_4_11, and_assoc]

end rule_BIA_50_4_11

namespace rule_BIA_50_5_trustee

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_50_5_trustee x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.premise "Between the notice of intention and the filing of the proposal" = true ∧
    x.performed "Between the filing of the notice of intention and the filing of a proposal, the trustee under the notice must advise on and take part in preparing the proposal, including negotiations on it." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_50_5_trustee, and_assoc]

end rule_BIA_50_5_trustee

namespace rule_BIA_50_6_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_50_6_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the court" = true ∧
    x.premise "A notice of intention or a proposal has been filed for the debtor" = true ∧
    x.premise "Notice is given to the secured creditors likely to be affected" = true ∧
    x.premise "The charge secures only obligations arising after the order" = true ∧
    x.invoked "On application by a debtor for whom a notice of intention or a proposal has been filed, and on notice to the secured creditors likely to be affected, the court may declare all or part of the debtor's property subject to a security or charge, in an amount it considers appropriate, in favour of a lender who agrees to lend an amount the court approves as required, having regard to the cash-flow statement. The charge may not secure an obligation that existed before the order." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_50_6_1, and_assoc]

end rule_BIA_50_6_1

namespace rule_BIA_50_6_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_50_6_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual debtor" = true ∧
    x.premise "The debtor is an individual" = true ∧
    x.defeats "50.6(1)" = false ∧
    x.performed "An individual may apply under 50.6(1) only if carrying on a business, and only property acquired for or used in the business may be charged." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_50_6_2, and_assoc]

end rule_BIA_50_6_2

namespace rule_BIA_50_6_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_50_6_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the court" = true ∧
    x.invoked "The court may order that the interim financing charge rank ahead of the claim of any secured creditor of the debtor." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_50_6_3, and_assoc]

end rule_BIA_50_6_3

namespace rule_BIA_50_6_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_50_6_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the court" = true ∧
    x.premise "The person favoured by the earlier order consents" = true ∧
    x.invoked "The court may rank the charge ahead of a charge from an earlier 50.6(1) order only with the consent of the person in whose favour the earlier order was made." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_50_6_4, and_assoc]

end rule_BIA_50_6_4

namespace rule_BIA_50_6_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_50_6_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the court" = true ∧
    x.performed "In deciding whether to make an interim financing order, the court must consider, among other things, (a) how long the debtor is expected to be in proceedings; (b) how its affairs will be managed; (c) whether management has the confidence of its major creditors; (d) whether the loan would enhance the prospects of a viable proposal; (e) the nature and value of its property; (f) whether any creditor would be materially prejudiced; and (g) the trustee's report on the cash-flow statement." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_50_6_5, and_assoc]

end rule_BIA_50_6_5

namespace rule_BIA_51_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_51_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.premise "The meeting is held within 21 days after the filing under s. 62(1)" = true ∧
    x.premise "The documents are sent at least 10 days before the meeting" = true ∧
    x.premise "The creditor list covers claims of $250 or more" = true ∧
    x.performed "The trustee must call a meeting of creditors, to be held within 21 days after the proposal is filed with the official receiver under s. 62(1), by sending every known creditor and the official receiver, at least 10 days before the meeting, (a) notice of its date, time and place; (b) a condensed statement of assets and liabilities; (c) a list of creditors with claims of $250 or more and their amounts; (d) a copy of the proposal; (e) blank forms of proof of claim, proof of secured claim (for secured creditors to whom the proposal was made) and proxy; and (f) a voting letter. What is prescribed (General Rules) is not encoded." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_51_1, and_assoc]

end rule_BIA_51_1

namespace rule_BIA_51_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_51_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.premise "An earlier meeting received a statement or list of assets, liabilities and creditors" = true ∧
    x.premise "The condition of the estate remains substantially the same" = true ∧
    x.defeats "51(1)" = false ∧
    x.invoked "Where a meeting of the debtor's creditors already received a statement or list of its assets, liabilities and creditors, and the estate remains substantially the same when the debtor requires the meeting on the proposal, the trustee may omit 51(1)(b) and (c)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_51_2, and_assoc]

end rule_BIA_51_2

namespace rule_BIA_51_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_51_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the official receiver" = true ∧
    x.performed "The official receiver or its nominee chairs the 51(1) meeting and decides any questions or disputes arising at it; any creditor may appeal such a decision to the court." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_51_3, and_assoc]

end rule_BIA_51_3

namespace rule_BIA_51_3_appeal

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_51_3_appeal x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a creditor" = true ∧
    x.invoked "Any creditor may appeal to the court a decision of the chair of the 51(1) meeting." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_51_3_appeal, and_assoc]

end rule_BIA_51_3_appeal

namespace rule_BIA_52

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_52 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the chair of the meeting" = true ∧
    x.premise "The creditors require the adjournment by ordinary resolution" = true ∧
    x.performed "Where the creditors so require by ordinary resolution at the meeting considering a proposal, the meeting must be adjourned to a time and place the chair fixes (a) for a further appraisal and investigation of the debtor's affairs and property; or (b) for the examination under oath of the debtor or another person believed to know its affairs or property; the transcribed testimony goes before the adjourned meeting or may be read in court on the approval application." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_52, and_assoc]

end rule_BIA_52

namespace rule_BIA_53

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_53 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a creditor" = true ∧
    x.premise "The creditor has proved a claim" = true ∧
    x.premise "The assent or dissent is received by the trustee at or before the meeting" = true ∧
    x.invoked "Any creditor who has proved a claim, secured or unsecured, may indicate assent to or dissent from the proposal to the trustee before the meeting, and an assent or dissent received at or before the meeting has effect as if the creditor had been present and voted. What is prescribed (General Rules) is not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_53, and_assoc]

end rule_BIA_53

namespace rule_BIA_54_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_54_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the creditors" = true ∧
    x.invoked "The creditors may, in accordance with s. 54, resolve to accept or refuse the proposal as made or as altered at the meeting or an adjournment." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_54_1, and_assoc]

end rule_BIA_54_1

namespace rule_BIA_54_2_a

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_54_2_a x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The creditor's claim is proven" = true ∧
    x.candidate "Creditors with proven claims entitled to vote on the proposal are (i) all unsecured creditors and (ii) the secured creditors for whose secured claims the proposal was made." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_54_2_a, and_assoc]

end rule_BIA_54_2_a

namespace rule_BIA_54_2_b

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_54_2_b x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "50(1.4)" = false ∧
    x.candidate "Creditors vote by class: (i) all unsecured claims form one class unless the proposal provides for more than one class of unsecured claim; (ii) the classes of secured claims are determined under s. 50(1.4)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_54_2_b, and_assoc]

end rule_BIA_54_2_b

namespace rule_BIA_54_2_c

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_54_2_c x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "The votes of secured creditors do not count for s. 54; they matter only for s. 62(2) (whether the proposal binds their class)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_54_2_c, and_assoc]

end rule_BIA_54_2_c

namespace rule_BIA_54_2_d

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_54_2_d x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Every class of unsecured creditors, other than an equity class unless the court orders otherwise, votes to accept" = true ∧
    x.premise "In each class, a majority in number of those present and voting votes yes" = true ∧
    x.premise "In each class, the yes votes are at least two thirds in value of the claims of those present and voting" = true ∧
    x.candidate "The proposal is deemed accepted by the creditors if, and only if, every class of unsecured creditors (other than a class of equity claims, unless the court orders otherwise) votes to accept by a majority in number and two thirds in value of the unsecured creditors of that class present in person or by proxy and voting. The formula gives the two-thirds value threshold; the majority in number is a count and stays in the conditions." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_54_2_d, and_assoc]

end rule_BIA_54_2_d

namespace rule_BIA_54_2_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_54_2_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For greater certainty, s. 224(1.2) of the Income Tax Act does not make secured claims, for 54(2), of Crown claims for amounts that could be subject to a demand under (a) ITA s. 224(1.2); (b) the provisions of the Canada Pension Plan or the Employment Insurance Act referring to it for contributions, premiums and related amounts; or (c) similar provincial legislation for withheld income-tax-like sums or contributions to a provincial pension plan of a province providing a comprehensive pension plan (CPP s. 3(1))." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_54_2_1, and_assoc]

end rule_BIA_54_2_1

namespace rule_BIA_54_2_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_54_2_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "No quorum of secured creditors for the class" = true ∧
    x.candidate "Where there is no quorum of secured creditors for a class of secured claims, the secured creditors of that class are deemed to have voted to refuse the proposal." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_54_2_2, and_assoc]

end rule_BIA_54_2_2

namespace rule_BIA_54_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_54_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a creditor related to the debtor" = true ∧
    x.premise "The creditor is related to the debtor" = true ∧
    x.performed "A creditor related to the debtor may vote against, but not for, acceptance of the proposal. Related persons (s. 4) are not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_54_3, and_assoc]

end rule_BIA_54_3

namespace rule_BIA_54_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_54_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.premise "The trustee is also a creditor" = true ∧
    x.performed "The trustee, as a creditor, may not vote on the proposal." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_54_4, and_assoc]

end rule_BIA_54_4

namespace rule_BIA_54_1_equity

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_54_1_equity x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The creditor holds an equity claim" = true ∧
    x.premise "The court has not ordered otherwise" = true ∧
    x.candidate "Despite 54(2)(a) and (b), creditors with equity claims form one class for those claims unless the court orders otherwise, and may not vote as members of that class at any meeting unless the court orders otherwise." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_54_1_equity, and_assoc]

end rule_BIA_54_1_equity

namespace rule_BIA_55

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_55 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the creditors" = true ∧
    x.premise "The debtor consents" = true ∧
    x.invoked "At a meeting considering a proposal, the creditors, with the debtor's consent, may include terms on the supervision of the debtor's affairs as they deem advisable." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_55, and_assoc]

end rule_BIA_55

namespace rule_BIA_56

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_56 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the creditors" = true ∧
    x.premise "No more than five inspectors" = true ∧
    x.invoked "The creditors may appoint one or more, but not more than five, inspectors of the debtor's estate, with an inspector's powers under the Act subject to any extension or restriction in the proposal." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_56, and_assoc]

end rule_BIA_56

namespace rule_BIA_57

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_57 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The creditors refuse the proposal" = true ∧
    x.premise "The proposal is in respect of an insolvent person" = true ∧
    x.candidate "Where the creditors refuse a proposal for an insolvent person, the insolvent person is deemed to have made an assignment." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_57, and_assoc]

end rule_BIA_57

namespace rule_BIA_57_b

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_57_b x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.premise "The creditors refused a proposal in respect of an insolvent person" = true ∧
    x.performed "On the deemed assignment that follows the creditors' refusal of the proposal, the trustee must without delay file with the official receiver a report of the deemed assignment in the prescribed form. What is prescribed (General Rules) is not encoded." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_57_b, and_assoc]

end rule_BIA_57_b

namespace rule_BIA_57_b_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_57_b_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the official receiver" = true ∧
    x.premise "The creditors refused a proposal in respect of an insolvent person" = true ∧
    x.performed "The official receiver must issue a certificate of assignment in the prescribed form, which has the same effect for the purposes of the Act as an assignment filed under s. 49. What is prescribed (General Rules) is not encoded." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_57_b_1, and_assoc]

end rule_BIA_57_b_1

namespace rule_BIA_57_c

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_57_c x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.premise "The creditors refused a proposal in respect of an insolvent person" = true ∧
    x.premise "Notice under (ii) is sent within 5 days after the certificate, where no quorum exists for (i)" = true ∧
    x.performed "The trustee must either (i) at once call a meeting of the creditors present, which is deemed a meeting under s. 102, or (ii) if there is no quorum for that, send notice of the s. 102 meeting within 5 days after the certificate is issued; at either meeting the creditors may by ordinary resolution, despite s. 14, affirm the trustee's appointment or appoint another licensed trustee. Section 102 is encoded by block bia-claims-priorities." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_57_c, and_assoc]

end rule_BIA_57_c

namespace rule_BIA_57_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_57_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the court" = true ∧
    x.premise "A declaration has been made under s. 50(12) or 50.4(11)" = true ∧
    x.premise "The appointment is in the best interests of the creditors" = true ∧
    x.invoked "Where a declaration has been made under s. 50(12) or 50.4(11), the court may appoint a trustee in place of the trustee under the notice of intention or proposal, if satisfied it is in the creditors' best interests." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_57_1, and_assoc]

end rule_BIA_57_1

namespace rule_BIA_58

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_58 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.premise "The creditors have accepted the proposal" = true ∧
    x.performed "On acceptance of a proposal by the creditors, the trustee must (a) within 5 days apply to the court for a hearing date for approval; (b) send notice of the hearing at least 15 days before it to the debtor, every creditor who has proved a claim, the person making the proposal and the official receiver; (c) send the official receiver a copy of its report at least 10 days before the hearing; and (d) file the report on the proposal with the court at least 2 days before the hearing. What is prescribed (General Rules) is not encoded." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_58, and_assoc]

end rule_BIA_58

namespace rule_BIA_59_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_59_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the court" = true ∧
    x.premise "Before approving the proposal" = true ∧
    x.performed "Before approving the proposal, the court must hear the trustee's report on its terms and on the debtor's conduct, and must hear the trustee, the debtor, the person making the proposal, any opposing, objecting or dissenting creditor and any further evidence it requires. What is prescribed (General Rules) is not encoded." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_59_1, and_assoc]

end rule_BIA_59_1

namespace rule_BIA_59_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_59_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the court" = true ∧
    x.premise "The terms are not reasonable, or not calculated to benefit the general body of creditors" = true ∧
    x.performed "The court must refuse to approve the proposal if it considers its terms not reasonable or not calculated to benefit the general body of creditors." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_59_2, and_assoc]

end rule_BIA_59_2

namespace rule_BIA_59_2_offence

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_59_2_offence x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the court" = true ∧
    x.premise "It is established that the debtor committed an offence under ss. 198 to 200" = true ∧
    x.invoked "The court may refuse to approve the proposal whenever it is established that the debtor has committed an offence under ss. 198 to 200." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_59_2_offence, and_assoc]

end rule_BIA_59_2_offence

namespace rule_BIA_59_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_59_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the court" = true ∧
    x.premise "A fact mentioned in s. 173 is proved against the debtor" = true ∧
    x.premise "The proposal does not provide reasonable security for at least fifty cents on the dollar, or the percentage the court directs" = true ∧
    x.performed "Where any fact in s. 173 is proved against the debtor, the court must refuse to approve the proposal unless it provides reasonable security for payment of at least fifty cents on the dollar on all unsecured claims provable against the estate, or a percentage the court directs. Section 173 is encoded by block bia-discharge. The formula gives the minimum secured payment at fifty cents on the dollar." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_59_3, and_assoc]

end rule_BIA_59_3

namespace rule_BIA_59_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_59_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the court" = true ∧
    x.premise "The court approves the proposal" = true ∧
    x.invoked "If the court approves a proposal, it may order the debtor's constating instrument amended in accordance with the proposal to reflect any change that may lawfully be made under federal or provincial law." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_59_4, and_assoc]

end rule_BIA_59_4

namespace rule_BIA_60_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_60_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the court" = true ∧
    x.premise "The proposal does not provide for the priority claims and the trustee's proper fees and expenses" = true ∧
    x.performed "The court may not approve a proposal that does not provide for payment, in priority to other claims, of all claims directed to be paid in priority in the distribution of the debtor's property, and of all proper fees and expenses of the trustee on the proposal proceedings or in the bankruptcy. The priority scheme (s. 136) is encoded by block bia-claims-priorities." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_60_1, and_assoc]

end rule_BIA_60_1

namespace rule_BIA_60_1_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_60_1_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the court" = true ∧
    x.premise "The Crown has not consented" = true ∧
    x.premise "The proposal does not provide for payment in full within six months after court approval" = true ∧
    x.performed "Unless the Crown consents, the court may not approve a proposal that does not provide for payment in full to the Crown, within six months after court approval, of all amounts outstanding when the notice of intention (or, if none, the proposal) was filed that could be subject to a demand under (a) ITA s. 224(1.2); (b) the CPP or EI provisions referring to it for contributions and premiums with related amounts; or (c) similar provincial legislation for withheld income-tax-like sums or contributions to a provincial pension plan of a province providing a comprehensive pension plan (CPP s. 3(1))." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_60_1_1, and_assoc]

end rule_BIA_60_1_1

namespace rule_BIA_60_1_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_60_1_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the court" = true ∧
    x.premise "The Crown shows a default on a post-filing remittance of a 60(1.1) amount" = true ∧
    x.performed "The court may not approve a proposal if, at the approval hearing, the Crown satisfies it that the debtor is in default on a remittance of a 60(1.1) amount that fell due after the notice of intention (or, if none, the proposal) was filed." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_60_1_2, and_assoc]

end rule_BIA_60_1_2

namespace rule_BIA_60_1_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_60_1_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the court" = true ∧
    x.premise "The proposal is in respect of an employer" = true ∧
    x.premise "The proposal does not provide for the payment, or the court is not satisfied it can and will be made" = true ∧
    x.performed "The court may not approve a proposal for an employer unless (a) it provides for payment to employees and former employees, immediately after approval, of at least what they would receive under s. 136(1)(d) if the employer had become bankrupt on the filing date of the notice of intention (or proposal), plus wages, salaries, commissions or compensation for services after that date and before approval, and travelling salespersons' proper disbursements for the same period; and (b) the court is satisfied the employer can and will make those payments. The formula gives the minimum payment." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_60_1_3, and_assoc]

end rule_BIA_60_1_3

namespace rule_BIA_60_1_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_60_1_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The proposal is in respect of an employer" = true ∧
    x.candidate "For voting on any question about a proposal for an employer, no person has a claim for an amount referred to in 60(1.3)(a)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_60_1_4, and_assoc]

end rule_BIA_60_1_4

namespace rule_BIA_60_1_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_60_1_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the court" = true ∧
    x.premise "The employer participates in a prescribed pension plan" = true ∧
    x.premise "The proposal does not provide for the payment, or the court is not satisfied it can and will be made" = true ∧
    x.performed "The court may not approve a proposal for an employer that participates in a prescribed pension plan unless (a) it provides for payment of the unpaid amounts owed to the plan's fund: (i) amounts deducted from employees' remuneration; (ii) for a federally regulated plan, the normal cost, the special payments to liquidate an unfunded liability or solvency deficiency, any other unfunded liability or solvency deficiency as at the filing date, defined contribution amounts and pooled registered pension plan amounts; (iii) for any other prescribed plan, the same amounts computed as if it were federally regulated; and (b) the court is satisfied the employer can and will pay them. The formula sums the unpaid amounts; the federal pension statutes and regulations that measure them are not encoded. What is prescribed (General Rules) is not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_60_1_5, and_assoc]

end rule_BIA_60_1_5

namespace rule_BIA_60_1_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_60_1_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the court" = true ∧
    x.premise "The relevant parties have an agreement on payment of the amounts" = true ∧
    x.premise "The relevant pension regulator approved the agreement" = true ∧
    x.invoked "Despite 60(1.5), the court may approve a proposal that does not provide for those pension amounts if satisfied the relevant parties have an agreement, approved by the relevant pension regulator, on paying them." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_60_1_6, and_assoc]

end rule_BIA_60_1_6

namespace rule_BIA_60_1_7

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_60_1_7 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the court" = true ∧
    x.premise "The proposal provides for payment of an equity claim" = true ∧
    x.premise "It does not provide that all non-equity claims are paid in full first" = true ∧
    x.performed "The court may not approve a proposal that provides for payment of an equity claim unless it provides that all claims that are not equity claims are paid in full before the equity claim is paid." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_60_1_7, and_assoc]

end rule_BIA_60_1_7

namespace rule_BIA_60_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_60_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.performed "All moneys payable under the proposal are paid to the trustee, who, after paying the proper fees and expenses in 60(1), must distribute them to the creditors." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_60_2, and_assoc]

end rule_BIA_60_2

namespace rule_BIA_60_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_60_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.premise "The proposal distributes notes, other evidence of obligations, or shares" = true ∧
    x.performed "Where the proposal distributes promissory notes or other evidence of the debtor's obligations, or shares of a corporate debtor, the trustee deals with them as nearly as may be in the manner of 60(2)." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_60_3, and_assoc]

end rule_BIA_60_3

namespace rule_BIA_60_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_60_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "147" = false ∧
    x.candidate "Section 147 (the levy) applies to all distributions by the trustee under 60(2) or (3). Section 147 is encoded by block bia-claims-priorities." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_60_4, and_assoc]

end rule_BIA_60_4

namespace rule_BIA_60_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_60_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the court" = true ∧
    x.defeats "60(1)" = false ∧
    x.defeats "60(1.1)" = false ∧
    x.defeats "60(1.2)" = false ∧
    x.defeats "60(1.3)" = false ∧
    x.defeats "60(1.4)" = false ∧
    x.defeats "60(1.5)" = false ∧
    x.defeats "60(1.6)" = false ∧
    x.defeats "60(1.7)" = false ∧
    x.invoked "Subject to 60(1) to (1.7), the court may either approve or refuse to approve the proposal." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_60_5, and_assoc]

end rule_BIA_60_5

namespace rule_BIA_61_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_61_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The proposal was made after bankruptcy" = true ∧
    x.premise "The court approved it" = true ∧
    x.premise "The proposal does not provide otherwise" = true ∧
    x.candidate "Court approval of a proposal made after bankruptcy annuls the bankruptcy and revests in the debtor, or another person the court approves, all the trustee's right, title and interest in the debtor's property, unless the proposal provides otherwise." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_61_1, and_assoc]

end rule_BIA_61_1

namespace rule_BIA_61_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_61_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The court refuses to approve the proposal" = true ∧
    x.premise "The proposal is in respect of an insolvent person" = true ∧
    x.candidate "Where the court refuses to approve a proposal for an insolvent person filed under s. 62, the insolvent person is deemed to have made an assignment." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_61_2, and_assoc]

end rule_BIA_61_2

namespace rule_BIA_61_2_b

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_61_2_b x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.premise "The court refused to approve a proposal in respect of an insolvent person" = true ∧
    x.performed "On the deemed assignment that follows the court's refusal to approve the proposal, the trustee must without delay file with the official receiver a report of the deemed assignment in the prescribed form. What is prescribed (General Rules) is not encoded." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_61_2_b, and_assoc]

end rule_BIA_61_2_b

namespace rule_BIA_61_2_b_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_61_2_b_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the official receiver" = true ∧
    x.premise "The court refused to approve a proposal in respect of an insolvent person" = true ∧
    x.performed "The official receiver must issue a certificate of assignment in the prescribed form, which has the same effect for the purposes of the Act as an assignment filed under s. 49. What is prescribed (General Rules) is not encoded." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_61_2_b_1, and_assoc]

end rule_BIA_61_2_b_1

namespace rule_BIA_61_2_c

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_61_2_c x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.premise "Within 5 days after the certificate of assignment is issued" = true ∧
    x.performed "Within 5 days after the certificate is issued, the trustee must send notice of the meeting of creditors under s. 102 (encoded by block bia-claims-priorities), at which the creditors may by ordinary resolution, despite s. 14, affirm the trustee's appointment or appoint another licensed trustee." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_61_2_c, and_assoc]

end rule_BIA_61_2_c

namespace rule_BIA_61_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_61_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the court" = true ∧
    x.premise "The court refuses to approve the proposal" = true ∧
    x.premise "The costs are not the trustee's" = true ∧
    x.performed "If the court refuses to approve the proposal, no costs incurred by the debtor on or incidental to the approval application, other than the trustee's costs, are allowed out of the debtor's estate." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_61_4, and_assoc]

end rule_BIA_61_4

namespace rule_BIA_62_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_62_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.premise "The proposal is in respect of an insolvent person" = true ∧
    x.performed "If a proposal is made for an insolvent person, the trustee must file with the official receiver a copy of the proposal and the prescribed statement of affairs. What is prescribed (General Rules) is not encoded." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_62_1, and_assoc]

end rule_BIA_62_1

namespace rule_BIA_62_1_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_62_1_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The proposal is in respect of an insolvent person" = true ∧
    x.defeats "14.06(8)" = false ∧
    x.candidate "Except for claims under s. 14.06(8), for a proposal by an insolvent person, creditors' claims are determined as at the filing of (a) the notice of intention or (b) the proposal, if no notice was filed." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_62_1_1, and_assoc]

end rule_BIA_62_1_1

namespace rule_BIA_62_1_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_62_1_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The proposal is in respect of a bankrupt" = true ∧
    x.defeats "14.06(8)" = false ∧
    x.candidate "Except for claims under s. 14.06(8), for a proposal by a bankrupt, creditors' claims are determined as at the date of the bankruptcy." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_62_1_2, and_assoc]

end rule_BIA_62_1_2

namespace rule_BIA_62_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_62_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The creditors accepted the proposal and the court approved it" = true ∧
    x.premise "For a secured class: a majority in number and at least two thirds in value of those present and voting voted yes" = true ∧
    x.defeats "62(2.1)" = false ∧
    x.candidate "Subject to 62(2.1), a proposal accepted by the creditors and approved by the court binds creditors for (a) all unsecured claims; and (b) the secured claims it was made for, in classes where the secured creditors voted to accept by a majority in number and two thirds in value of those present or represented by proxy and voting. The formula gives the two-thirds value threshold for a secured class." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_62_2, and_assoc]

end rule_BIA_62_2

namespace rule_BIA_62_2_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_62_2_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the insolvent person" = true ∧
    x.premise "The debt or liability is one referred to in s. 178(1)" = true ∧
    x.premise "The proposal does not explicitly compromise it, or that creditor did not vote to accept" = true ∧
    x.defeats "liability for a debt or liability referred to in s. 178(1)" = false ∧
    x.candidate "An accepted and approved proposal does not release the insolvent person from a debt or liability in s. 178(1) unless the proposal explicitly provides for compromising it and the creditor concerned voted to accept. Section 178 is encoded by block bia-discharge." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_62_2_1, and_assoc]

end rule_BIA_62_2_1

namespace rule_BIA_62_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_62_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a creditor" = true ∧
    x.defeats "the liability of any person who would not be released by the debtor's discharge" = false ∧
    x.candidate "A creditor's acceptance of a proposal does not release any person who would not be released by the debtor's discharge under the Act." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_62_3, and_assoc]

end rule_BIA_62_3

namespace rule_BIA_62_1_default

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_62_1_default x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.premise "Default is made in the performance of a provision in the proposal" = true ∧
    x.premise "The default is not waived by the inspectors or, if none, the creditors" = true ∧
    x.premise "The default is not remedied within the prescribed time" = true ∧
    x.performed "Where (a) a provision of a proposal is in default, (b) the default is not waived by the inspectors (or, if none, by the creditors), and (c) the insolvent person does not remedy it within the prescribed time, the trustee must inform all the creditors and the official receiver within the prescribed time and in the prescribed form and manner. What is prescribed (General Rules) is not encoded." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_62_1_default, and_assoc]

end rule_BIA_62_1_default

namespace rule_BIA_63_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_63_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the court" = true ∧
    x.premise "Default in performing a provision, or the proposal cannot continue without injustice or undue delay, or approval was obtained by fraud" = true ∧
    x.premise "An application is made" = true ∧
    x.invoked "Where a provision of a proposal is in default, or it appears to the court that the proposal cannot continue without injustice or undue delay or that court approval was obtained by fraud, the court may, on application and with the notice it directs to the debtor and, if applicable, the trustee and the creditors, annul the proposal." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_63_1, and_assoc]

end rule_BIA_63_1

namespace rule_BIA_63_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_63_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "An annulment order has been made under 63(1)" = true ∧
    x.defeats "the validity of any sale, disposition of property or payment duly made, or anything duly done under the proposal" = false ∧
    x.candidate "An annulment order is without prejudice to any sale, disposition of property, payment or other thing duly done under the proposal, and a guarantee given under the proposal stays in force on its terms." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_63_2, and_assoc]

end rule_BIA_63_2

namespace rule_BIA_63_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_63_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the court" = true ∧
    x.premise "The debtor is afterwards convicted of an offence under the Act" = true ∧
    x.premise "The trustee or a creditor requests the annulment" = true ∧
    x.invoked "Although accepted or approved, a proposal may be annulled by court order at the request of the trustee or any creditor whenever the debtor is afterwards convicted of an offence under the Act." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_63_3, and_assoc]

end rule_BIA_63_3

namespace rule_BIA_63_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_63_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The proposal is annulled" = true ∧
    x.candidate "On annulment of a proposal the debtor is deemed to have made an assignment, and the annulling order must say so." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_63_4, and_assoc]

end rule_BIA_63_4

namespace rule_BIA_63_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_63_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.premise "An order annulling the proposal has been made" = true ∧
    x.performed "Within 5 days after an annulment order, the trustee must send notice of the s. 102 meeting, where the creditors may by ordinary resolution, despite s. 14, affirm the trustee or appoint another licensed trustee." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_63_5, and_assoc]

end rule_BIA_63_5

namespace rule_BIA_63_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_63_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee and the official receiver" = true ∧
    x.premise "An order annulling the proposal has been made" = true ∧
    x.performed "After an annulment order, the trustee must at once file a report with the official receiver, who must then issue a certificate of assignment with the same effect as an assignment under s. 49. What is prescribed (General Rules) is not encoded." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_63_6, and_assoc]

end rule_BIA_63_6

namespace rule_BIA_64_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_64_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the court" = true ∧
    x.premise "A notice of intention or a proposal has been filed for the debtor" = true ∧
    x.premise "The director impairs or is likely to impair a viable proposal, or acts or is likely to act inappropriately" = true ∧
    x.invoked "On application by any interested person, the court may remove from office any director of a debtor for whom a notice of intention or a proposal has been filed if satisfied the director is unreasonably impairing, or is likely to unreasonably impair, the possibility of a viable proposal, or is acting or likely to act inappropriately as a director in the circumstances." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_64_1, and_assoc]

end rule_BIA_64_1

namespace rule_BIA_64_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_64_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the court" = true ∧
    x.premise "A vacancy was created under 64(1)" = true ∧
    x.invoked "The court may by order fill any vacancy created by a removal under 64(1)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_64_2, and_assoc]

end rule_BIA_64_2

namespace rule_BIA_64_1_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_64_1_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the court" = true ∧
    x.premise "A notice of intention or a proposal has been filed" = true ∧
    x.premise "Notice is given to the secured creditors likely to be affected" = true ∧
    x.premise "The obligations are incurred after the filing" = true ∧
    x.invoked "On application by a person for whom a notice of intention or a proposal has been filed, and on notice to the secured creditors likely to be affected, the court may declare all or part of the person's property subject to a security or charge, in an amount it considers appropriate, in favour of a director or officer, to indemnify them against obligations and liabilities they may incur as director or officer after the filing." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_64_1_1, and_assoc]

end rule_BIA_64_1_1

namespace rule_BIA_64_1_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_64_1_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the court" = true ∧
    x.invoked "The court may order that the indemnification charge rank ahead of the claim of any secured creditor of the person." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_64_1_2, and_assoc]

end rule_BIA_64_1_2

namespace rule_BIA_64_1_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_64_1_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the court" = true ∧
    x.premise "Adequate indemnification insurance is available at a reasonable cost" = true ∧
    x.defeats "64.1(1)" = false ∧
    x.performed "The court may not make the indemnification order if in its opinion the person could obtain adequate indemnification insurance for the director or officer at a reasonable cost." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_64_1_3, and_assoc]

end rule_BIA_64_1_3

namespace rule_BIA_64_1_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_64_1_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the court" = true ∧
    x.premise "The obligation resulted from gross negligence or wilful misconduct (in Quebec, gross or intentional fault)" = true ∧
    x.defeats "64.1(1)" = false ∧
    x.performed "The court must declare that the charge does not apply to a specific obligation or liability incurred by a director or officer as a result of their gross negligence or wilful misconduct or, in Quebec, gross or intentional fault." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_64_1_4, and_assoc]

end rule_BIA_64_1_4

namespace rule_BIA_64_2_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_64_2_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the court" = true ∧
    x.premise "A notice of intention or a proposal has been filed" = true ∧
    x.premise "Notice is given to the secured creditors likely to be affected" = true ∧
    x.premise "For (c): the court is satisfied the charge is necessary for that person's effective participation" = true ∧
    x.invoked "On notice to the secured creditors likely to be affected, the court may declare all or part of the property of a person for whom a notice of intention or a proposal has been filed subject to a security or charge, in an amount it considers appropriate, for the fees and expenses of (a) the trustee and the experts it engages; (b) experts the person engages for the Division I proceedings; and (c) experts engaged by any other interested person, if the charge is necessary for that person's effective participation." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_64_2_1, and_assoc]

end rule_BIA_64_2_1

namespace rule_BIA_64_2_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_64_2_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the court" = true ∧
    x.invoked "The court may order that the fees charge rank ahead of the claim of any secured creditor of the person." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_64_2_2, and_assoc]

end rule_BIA_64_2_2

namespace rule_BIA_64_2_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_64_2_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the court" = true ∧
    x.premise "The person is an individual" = true ∧
    x.defeats "64.2(1)" = false ∧
    x.performed "For an individual, the court may make the fees charge order only if the individual carries on a business, and only property acquired for or used in the business may be charged." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_64_2_3, and_assoc]

end rule_BIA_64_2_3

namespace rule_BIA_65

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_65 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the person making the proposal" = true ∧
    x.premise "The proposal is conditional on a purchase, payment or contribution by the creditors" = true ∧
    x.performed "A proposal conditional on creditors buying shares or securities, or on any other payment or contribution by them, must provide that the claim of any creditor who elects not to participate is valued by the court and paid in cash on approval of the proposal." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_65, and_assoc]

end rule_BIA_65

namespace rule_BIA_65_1_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_65_1_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "any person" = true ∧
    x.premise "A notice of intention or a proposal has been filed" = true ∧
    x.premise "The only reason is the insolvency or the filing" = true ∧
    x.performed "Once a notice of intention or a proposal has been filed for an insolvent person, no person may terminate or amend an agreement with it (including a security agreement), or claim an accelerated payment or a forfeiture of the term, by reason only that (a) it is insolvent; or (b) the notice of intention or proposal has been filed." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_65_1_1, and_assoc]

end rule_BIA_65_1_1

namespace rule_BIA_65_1_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_65_1_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The agreement is a lease or a licensing agreement" = true ∧
    x.candidate "For a lease or licensing agreement, 65.1(1) also bars acting by reason only that (c) the insolvent person has not paid rent, royalties or similar payments for a period before the filing of the notice of intention (or, if none, the proposal)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_65_1_2, and_assoc]

end rule_BIA_65_1_2

namespace rule_BIA_65_1_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_65_1_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a public utility" = true ∧
    x.premise "A notice of intention or a proposal has been filed" = true ∧
    x.premise "The only reason is the insolvency, the filing, or non-payment for pre-filing services" = true ∧
    x.performed "Once a notice of intention or a proposal has been filed, no public utility may discontinue service to the insolvent person by reason only that (a) it is insolvent; (b) the filing was made; or (c) it has not paid for services or material provided before the filing." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_65_1_3, and_assoc]

end rule_BIA_65_1_3

namespace rule_BIA_65_1_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_65_1_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "65.1(1)" = false ∧
    x.defeats "65.1(2)" = false ∧
    x.defeats "65.1(3)" = false ∧
    x.candidate "Subsections 65.1(1) to (3) do not (a) prohibit requiring immediate payment for goods, services, use of leased or licensed property or other consideration provided after the filing; or (b) require any further advance of money or credit." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_65_1_4, and_assoc]

end rule_BIA_65_1_4

namespace rule_BIA_65_1_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_65_1_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "any person" = true ∧
    x.performed "Any provision of an agreement that provides for or permits anything that in substance is contrary to 65.1(1) to (3) is of no force or effect." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_65_1_5, and_assoc]

end rule_BIA_65_1_5

namespace rule_BIA_65_1_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_65_1_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the court" = true ∧
    x.premise "The applicant shows the subsections would likely cause it significant financial hardship" = true ∧
    x.defeats "65.1(1)" = false ∧
    x.defeats "65.1(2)" = false ∧
    x.defeats "65.1(3)" = false ∧
    x.invoked "On application by a party to an agreement or a public utility, the court may declare that 65.1(1) to (3) do not apply, or apply only to the extent declared, if the applicant shows their operation would likely cause it significant financial hardship." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_65_1_6, and_assoc]

end rule_BIA_65_1_6

namespace rule_BIA_65_1_7

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_65_1_7 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a party to an eligible financial contract or a clearing agent" = true ∧
    x.defeats "65.1(1)" = false ∧
    x.candidate "Subsection 65.1(1) does not apply (a) to an eligible financial contract; or (b) to prevent a member of the Canadian Payments Association from ceasing to act as clearing agent or group clearer for an insolvent person under the Canadian Payments Act and the Association's by-laws and rules." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_65_1_7, and_assoc]

end rule_BIA_65_1_7

namespace rule_BIA_65_1_9

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_65_1_9 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a party to an eligible financial contract" = true ∧
    x.premise "The contract was entered into before the filing" = true ∧
    x.premise "It is terminated on or after the filing" = true ∧
    x.premise "The action is in accordance with the contract" = true ∧
    x.invoked "Despite ss. 69(1) and 69.1(1), for an eligible financial contract entered into before the filing of the notice of intention (or, if none, the proposal) and terminated on or after it, the following are permitted, but only in accordance with the contract: (a) netting, setting off or compensation of obligations; and (b) any dealing with financial collateral, including its sale, foreclosure or (in Quebec) surrender, and setting off or applying its proceeds or value." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_65_1_9, and_assoc]

end rule_BIA_65_1_9

namespace rule_BIA_65_1_10

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_65_1_10 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Net termination values are owed by the insolvent person under the contract" = true ∧
    x.candidate "If net termination values under such an eligible financial contract are owed by the insolvent person to another party, that party is deemed, for ss. 69(1)(a) and 69.1(1)(a), a creditor with a claim provable in bankruptcy for those values." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_65_1_10, and_assoc]

end rule_BIA_65_1_10

namespace rule_BIA_65_11_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_65_11_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a debtor" = true ∧
    x.premise "A notice of intention or a proposal has been filed" = true ∧
    x.premise "The debtor was a party to the agreement on the filing day" = true ∧
    x.premise "The trustee approves the disclaimer or resiliation" = true ∧
    x.defeats "65.11(3)" = false ∧
    x.defeats "65.11(4)" = false ∧
    x.invoked "Subject to 65.11(3) and (4), a debtor for whom a notice of intention or a proposal has been filed may, on notice to the other parties and the trustee, disclaim or resiliate any agreement it was party to on the filing day; it may not give notice unless the trustee approves. What is prescribed (General Rules) is not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_65_11_1, and_assoc]

end rule_BIA_65_11_1

namespace rule_BIA_65_11_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_65_11_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual debtor" = true ∧
    x.premise "The debtor is an individual" = true ∧
    x.performed "An individual may disclaim or resiliate under 65.11(1) only if carrying on a business, and only an agreement relating to the business." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_65_11_2, and_assoc]

end rule_BIA_65_11_2

namespace rule_BIA_65_11_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_65_11_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a party to the agreement" = true ∧
    x.premise "Within 15 days after the debtor gives notice" = true ∧
    x.invoked "Within 15 days after the debtor's notice, a party to the agreement may, on notice to the other parties and the trustee, apply to the court for an order that the agreement not be disclaimed or resiliated." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_65_11_3, and_assoc]

end rule_BIA_65_11_3

namespace rule_BIA_65_11_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_65_11_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a debtor" = true ∧
    x.premise "The trustee does not approve" = true ∧
    x.invoked "If the trustee does not approve the proposed disclaimer or resiliation, the debtor may, on notice to the other parties and the trustee, apply to the court for an order that the agreement be disclaimed or resiliated." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_65_11_4, and_assoc]

end rule_BIA_65_11_4

namespace rule_BIA_65_11_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_65_11_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the court" = true ∧
    x.performed "In deciding whether to make the order, the court must consider, among other things, (a) whether the trustee approved; (b) whether the disclaimer or resiliation would enhance the prospects of a viable proposal; and (c) whether it would likely cause significant financial hardship to a party." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_65_11_5, and_assoc]

end rule_BIA_65_11_5

namespace rule_BIA_65_11_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_65_11_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "An agreement is disclaimed or resiliated (a) if no 65.11(3) application is made, 30 days after the debtor's notice; (b) if the court dismisses that application, 30 days after the notice or a later day the court fixes; or (c) if the court orders it under 65.11(4), 30 days after the notice or a later day the court fixes." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_65_11_6, and_assoc]

end rule_BIA_65_11_6

namespace rule_BIA_65_11_7

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_65_11_7 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a licensee of intellectual property" = true ∧
    x.premise "The debtor granted the party a right to use intellectual property" = true ∧
    x.premise "The party continues to perform its obligations on the use" = true ∧
    x.defeats "the party's right to use the intellectual property" = false ∧
    x.candidate "If the debtor granted a party a right to use intellectual property, the disclaimer or resiliation does not affect that right (including enforcing an exclusive use) for the term of the agreement and any extension as of right, as long as the party keeps performing its obligations on that use." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_65_11_7, and_assoc]

end rule_BIA_65_11_7

namespace rule_BIA_65_11_8

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_65_11_8 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The agreement is disclaimed or resiliated" = true ∧
    x.premise "The party suffers a loss in relation to it" = true ∧
    x.candidate "A party who suffers a loss in relation to a disclaimer or resiliation is considered to have a provable claim." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_65_11_8, and_assoc]

end rule_BIA_65_11_8

namespace rule_BIA_65_11_9

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_65_11_9 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a debtor" = true ∧
    x.premise "A party to the agreement requests the reasons" = true ∧
    x.performed "On request by a party, the debtor must give written reasons for the proposed disclaimer or resiliation within 5 days after the request." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_65_11_9, and_assoc]

end rule_BIA_65_11_9

namespace rule_BIA_65_11_10

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_65_11_10 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "65.11(1)" = false ∧
    x.candidate "Section 65.11 does not apply to (a) an eligible financial contract; (b) a lease under s. 65.2(1); (c) a collective agreement; (d) a financing agreement where the debtor is the borrower; or (e) a lease of real property or an immovable where the debtor is the lessor." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_65_11_10, and_assoc]

end rule_BIA_65_11_10

namespace rule_BIA_65_12_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_65_12_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an insolvent person" = true ∧
    x.premise "A notice of intention or a proposal has been filed" = true ∧
    x.premise "The insolvent person is a party to a collective agreement" = true ∧
    x.premise "The insolvent person cannot reach a voluntary agreement with the bargaining agent" = true ∧
    x.premise "Five days' notice is given to the bargaining agent" = true ∧
    x.invoked "An insolvent person for whom a notice of intention or a proposal has been filed, who is party to a collective agreement and cannot reach a voluntary agreement with the bargaining agent to revise it, may, on 5 days' notice to the bargaining agent, apply to the court for an order authorizing it to serve a notice to bargain under the governing collective bargaining law." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_65_12_1, and_assoc]

end rule_BIA_65_12_1

namespace rule_BIA_65_12_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_65_12_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the court" = true ∧
    x.premise "No viable proposal is possible under the agreement's terms" = true ∧
    x.premise "Good faith efforts to renegotiate have been made" = true ∧
    x.premise "Without the order irreparable damage is likely" = true ∧
    x.invoked "The court may issue the order only if satisfied that (a) the insolvent person could not make a viable proposal given the collective agreement's terms; (b) it has made good faith efforts to renegotiate; and (c) failing to issue the order is likely to cause it irreparable damage." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_65_12_2, and_assoc]

end rule_BIA_65_12_2

namespace rule_BIA_65_12_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_65_12_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the court and the trustee" = true ∧
    x.performed "The creditors' vote on a proposal may not be delayed solely because the period under the governing collective bargaining law has not expired." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_65_12_3, and_assoc]

end rule_BIA_65_12_3

namespace rule_BIA_65_12_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_65_12_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The parties agree to revise the collective agreement after proceedings began" = true ∧
    x.candidate "If the parties agree to revise the collective agreement after proceedings under the Act have begun, the bargaining agent has a claim, as an unsecured creditor, for the value of its concessions for the remaining term." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_65_12_4, and_assoc]

end rule_BIA_65_12_4

namespace rule_BIA_65_12_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_65_12_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the court" = true ∧
    x.premise "The bargaining agent applies, on notice" = true ∧
    x.premise "The insolvent person has been authorized to serve a notice to bargain" = true ∧
    x.invoked "On application by the bargaining agent, and only after the insolvent person has been authorized to serve a notice to bargain, the court may order the person to make available specified information on the insolvent person's business or financial affairs relevant to the collective bargaining." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_65_12_5, and_assoc]

end rule_BIA_65_12_5

namespace rule_BIA_65_12_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_65_12_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For greater certainty, a collective agreement the parties have not agreed to revise remains in force." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_65_12_6, and_assoc]

end rule_BIA_65_12_6

namespace rule_BIA_65_12_7

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_65_12_7 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For s. 65.12, the parties to a collective agreement are the insolvent person and the bargaining agent bound by it." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_65_12_7, and_assoc]

end rule_BIA_65_12_7

namespace rule_BIA_65_13_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_65_13_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an insolvent person" = true ∧
    x.premise "A notice of intention or a proposal has been filed" = true ∧
    x.premise "The sale or disposition is outside the ordinary course of business" = true ∧
    x.premise "The court has not authorized it" = true ∧
    x.performed "An insolvent person for whom a notice of intention or a proposal has been filed may not sell or dispose of assets outside the ordinary course of business unless the court authorizes it; the court may do so despite any requirement for shareholder approval." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_65_13_1, and_assoc]

end rule_BIA_65_13_1

namespace rule_BIA_65_13_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_65_13_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the court" = true ∧
    x.premise "The insolvent person is an individual carrying on a business" = true ∧
    x.performed "For an individual carrying on a business, the court may authorize the sale or disposition only of assets acquired for or used in the business." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_65_13_2, and_assoc]

end rule_BIA_65_13_2

namespace rule_BIA_65_13_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_65_13_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an insolvent person" = true ∧
    x.premise "The insolvent person applies for an authorization" = true ∧
    x.performed "An insolvent person applying for authorization must give notice of the application to the secured creditors likely to be affected." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_65_13_3, and_assoc]

end rule_BIA_65_13_3

namespace rule_BIA_65_13_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_65_13_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the court" = true ∧
    x.performed "In deciding whether to authorize, the court must consider, among other things, (a) whether the sale process was reasonable; (b) whether the trustee approved it; (c) whether the trustee reported that the sale would be more beneficial to creditors than one in bankruptcy; (d) how far creditors were consulted; (e) the effects on creditors and other interested parties; and (f) whether the consideration is reasonable and fair, taking market value into account." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_65_13_4, and_assoc]

end rule_BIA_65_13_4

namespace rule_BIA_65_13_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_65_13_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the court" = true ∧
    x.premise "The buyer is related to the insolvent person" = true ∧
    x.premise "Good faith efforts to sell to unrelated persons were not made, or the consideration is not superior" = true ∧
    x.performed "If the sale is to a person related to the insolvent person, the court may authorize it, after considering 65.13(4), only if satisfied that (a) good faith efforts were made to sell to unrelated persons; and (b) the consideration is better than under any other offer made in the sale process." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_65_13_5, and_assoc]

end rule_BIA_65_13_5

namespace rule_BIA_65_13_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_65_13_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For 65.13(5), a person related to the insolvent person includes (a) its directors and officers; (b) a person who has or had, directly or indirectly, control in fact of it; and (c) a person related to a person in (a) or (b). Related persons (s. 4) are not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_65_13_6, and_assoc]

end rule_BIA_65_13_6

namespace rule_BIA_65_13_7

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_65_13_7 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the court" = true ∧
    x.premise "The court authorizes the sale free and clear" = true ∧
    x.invoked "The court may authorize a sale free and clear of any security, charge or other restriction, and if it does it must order that other assets or the sale proceeds be subject to a security, charge or restriction in favour of the affected creditor." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_65_13_7, and_assoc]

end rule_BIA_65_13_7

namespace rule_BIA_65_13_8

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_65_13_8 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the court" = true ∧
    x.premise "The court is not satisfied the employee and pension payments can and will be made" = true ∧
    x.performed "The court may authorize the sale only if satisfied the insolvent person can and will make the payments s. 60(1.3)(a) and (1.5)(a) would have required had the court approved the proposal." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_65_13_8, and_assoc]

end rule_BIA_65_13_8

namespace rule_BIA_65_13_9

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_65_13_9 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a licensee of intellectual property" = true ∧
    x.premise "The agreement existed on the filing day" = true ∧
    x.premise "The agreement grants the other party a right to use intellectual property included in a sale authorized under 65.13(7)" = true ∧
    x.premise "The other party continues to perform its obligations on the use" = true ∧
    x.defeats "the other party's right to use the intellectual property" = false ∧
    x.candidate "If on the filing day the insolvent person is party to an agreement granting another party a right to use intellectual property included in an authorized sale, the sale does not affect that right (including enforcing an exclusive use) for the term and any extension as of right, as long as the party keeps performing its obligations on that use." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_65_13_9, and_assoc]

end rule_BIA_65_13_9

namespace rule_BIA_65_2_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_65_2_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an insolvent person" = true ∧
    x.premise "The insolvent person is a commercial lessee of real property or an immovable" = true ∧
    x.premise "Between the notice of intention and the proposal, or on filing the proposal" = true ∧
    x.premise "Thirty days' notice is given to the lessor" = true ∧
    x.defeats "65.2(2)" = false ∧
    x.invoked "Between the filing of a notice of intention and the filing of a proposal, or on filing a proposal, an insolvent commercial lessee under a lease of real property or an immovable may disclaim or resiliate the lease on 30 days' notice to the lessor, subject to 65.2(2). What is prescribed (General Rules) is not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_65_2_1, and_assoc]

end rule_BIA_65_2_1

namespace rule_BIA_65_2_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_65_2_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the court" = true ∧
    x.premise "The lessor applies within 15 days after the notice" = true ∧
    x.premise "On notice to any parties that the court may direct" = true ∧
    x.defeats "65.2(3)" = false ∧
    x.performed "Within 15 days after notice of the disclaimer or resiliation, the lessor may apply for a declaration that 65.2(1) does not apply to the lease, and the court, on notice to any parties that it may direct and subject to 65.2(3), must make it." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_65_2_2, and_assoc]

end rule_BIA_65_2_2

namespace rule_BIA_65_2_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_65_2_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the court" = true ∧
    x.premise "No viable proposal is possible without disclaiming this lease and the others" = true ∧
    x.performed "No 65.2(2) declaration may be made if the court is satisfied the insolvent person could not make a viable proposal without disclaiming or resiliating this lease and all the other leases it has disclaimed or resiliated." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_65_2_3, and_assoc]

end rule_BIA_65_2_3

namespace rule_BIA_65_2_4_a

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_65_2_4_a x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The lease is disclaimed or resiliated under 65.2(1)" = true ∧
    x.candidate "If a lease is disclaimed or resiliated under 65.2(1), the lessor has no claim for accelerated rent." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_65_2_4_a, and_assoc]

end rule_BIA_65_2_4_a

namespace rule_BIA_65_2_4_b

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_65_2_4_b x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the person making the proposal" = true ∧
    x.premise "The lease is disclaimed or resiliated under 65.2(1)" = true ∧
    x.performed "The proposal must state whether the lessor may prove a claim for its actual losses from the disclaimer or resiliation, or for the lesser of (i) the rent for the first year after it takes effect plus fifteen per cent of the rent for the rest of the term after that year, and (ii) three years' rent. The formula gives the second measure." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_65_2_4_b, and_assoc]

end rule_BIA_65_2_4_b

namespace rule_BIA_65_2_4_c

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_65_2_4_c x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the lessor" = true ∧
    x.premise "The lease is disclaimed or resiliated under 65.2(1)" = true ∧
    x.invoked "The lessor may file a proof of claim as the proposal indicates." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_65_2_4_c, and_assoc]

end rule_BIA_65_2_4_c

namespace rule_BIA_65_2_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_65_2_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the person making the proposal" = true ∧
    x.performed "The lessor's claim must be put either (a) in a separate class of similar lessors' claims; or (b) in a class of unsecured claims that includes creditors who are not lessors." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_65_2_5, and_assoc]

end rule_BIA_65_2_5

namespace rule_BIA_65_2_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_65_2_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the lessor" = true ∧
    x.invoked "The lessor may vote on the proposal in whichever class its claim is in, for the amount of the claim as proven." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_65_2_6, and_assoc]

end rule_BIA_65_2_6

namespace rule_BIA_65_2_7

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_65_2_7 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the court" = true ∧
    x.premise "An application is made after the proposal is filed" = true ∧
    x.invoked "On application at any time after the proposal is filed, the court may determine the classes of lessors' claims and the class into which a particular lessor's claim falls." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_65_2_7, and_assoc]

end rule_BIA_65_2_7

namespace rule_BIA_65_2_8

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_65_2_8 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "146" = false ∧
    x.candidate "Subsections 65.2(1) to (7) do not affect s. 146 (landlord and tenant rights in a bankruptcy) if the lessee becomes bankrupt. Section 146 is encoded by block bia-claims-priorities." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_65_2_8, and_assoc]

end rule_BIA_65_2_8

namespace rule_BIA_65_21

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_65_21 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The proposal concerns a bankrupt commercial lessee" = true ∧
    x.premise "The lease was surrendered, disclaimed or resiliated in the bankruptcy" = true ∧
    x.defeats "65.2(3)" = false ∧
    x.defeats "65.2(4)(a)" = false ∧
    x.defeats "65.2(4)(b)" = false ∧
    x.defeats "65.2(4)(c)" = false ∧
    x.defeats "65.2(5)" = false ∧
    x.defeats "65.2(6)" = false ∧
    x.defeats "65.2(7)" = false ∧
    x.candidate "Where, in a proposal by a bankrupt commercial lessee of real property or an immovable, the lease was surrendered, disclaimed or resiliated in the bankruptcy, 65.2(3) to (7) apply as if the person were an insolvent person who had disclaimed or resiliated under those provisions." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_65_21, and_assoc]

end rule_BIA_65_21

namespace rule_BIA_65_22

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_65_22 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The lease was disclaimed or resiliated under 65.2(1)" = true ∧
    x.premise "Bankruptcy follows court approval and precedes full performance" = true ∧
    x.candidate "If an insolvent person who disclaimed or resiliated a lease under 65.2(1) becomes bankrupt after court approval of the proposal and before it is fully performed, the lessor's claim for losses from the disclaimer (including accelerated rent) is reduced by the compensation paid under the proposal for those losses. The formula floors the reduced claim at zero." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_65_22, and_assoc]

end rule_BIA_65_22

namespace rule_BIA_65_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_65_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.premise "The proposal is fully performed" = true ∧
    x.performed "When a proposal is fully performed, the trustee must give a certificate to that effect to the debtor and the official receiver. What is prescribed (General Rules) is not encoded." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_65_3, and_assoc]

end rule_BIA_65_3

namespace rule_BIA_66_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_66_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "this Act" = false ∧
    x.defeats "Division II of this Part" = false ∧
    x.candidate "All the Act's provisions, except Division II of Part III, apply as far as applicable, with the necessary modifications, to Division I proposals." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_66_1, and_assoc]

end rule_BIA_66_1

namespace rule_BIA_66_1_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_66_1_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the court" = true ∧
    x.premise "The court is deciding an order under s. 84.1(1) in a proposal" = true ∧
    x.performed "For 66(1), in deciding whether to order an assignment of the debtor's rights under s. 84.1(1), the court must consider, besides the s. 84.1(3) factors, whether the trustee approved the proposed assignment. Section 84.1 is encoded by block bia-property-exemptions." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_66_1_1, and_assoc]

end rule_BIA_66_1_1

namespace rule_BIA_66_1_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_66_1_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.premise "One of the three events has occurred" = true ∧
    x.performed "For 66(1), the trustee must prepare the s. 151 final statement of receipts and disbursements without delay after (a) the debtor files or is deemed to file an assignment; (b) the trustee informs the creditors and the official receiver of a default under the proposal; or (c) the trustee gives the s. 65.3 certificate." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_66_1_2, and_assoc]

end rule_BIA_66_1_2

namespace rule_BIA_66_1_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_66_1_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the official receiver" = true ∧
    x.premise "Before the proposal is approved or the person becomes bankrupt" = true ∧
    x.performed "For 66(1), the official receiver's examination under oath under s. 161(1) is held, on the attendance of the person for whom a notice of intention or proposal was filed, before court approval of the proposal or the person's bankruptcy." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_66_1_3, and_assoc]

end rule_BIA_66_1_3

namespace rule_BIA_66_1_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_66_1_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.invoked "Division I may be applied together with a federal or provincial Act that authorizes or provides for the sanction of compromises or arrangements between a corporation and its shareholders or a class of them." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_66_1_4, and_assoc]

end rule_BIA_66_1_4

namespace rule_BIA_66_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_66_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "any person" = true ∧
    x.premise "For (b): a CCAA compromise or arrangement is proposed and not yet agreed to or sanctioned" = true ∧
    x.performed "Despite the Companies' Creditors Arrangement Act, (a) proceedings begun under that Act may not be dealt with or continued under this Act; and (b) Part III proceedings may not be begun for a company while a compromise or arrangement proposed under that Act has not been agreed to by the creditors or sanctioned by the court." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_66_2, and_assoc]

end rule_BIA_66_2

namespace rule_BIA_66_11_a

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_66_11_a x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In Division II, administrator means (a) a trustee, or (b) a person appointed or designated by the Superintendent to administer consumer proposals." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_66_11_a, and_assoc]

end rule_BIA_66_11_a

namespace rule_BIA_66_11_cd

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_66_11_cd x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The person is an individual" = true ∧
    x.premise "The individual is bankrupt or insolvent" = true ∧
    x.premise "Aggregate debts, less debts secured by the principal residence, are not more than $250,000 (or the prescribed amount)" = true ∧
    x.candidate "In Division II, consumer debtor means an individual who is bankrupt or insolvent and whose aggregate debts, excluding debts secured by the individual's principal residence, are not more than $250,000 or another prescribed amount. The formula gives the debts counted against the limit. What is prescribed (General Rules) is not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_66_11_cd, and_assoc]

end rule_BIA_66_11_cd

namespace rule_BIA_66_11_cp

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_66_11_cp x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In Division II, consumer proposal means a proposal made under Division II." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_66_11_cp, and_assoc]

end rule_BIA_66_11_cp

namespace rule_BIA_66_12_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_66_12_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a consumer debtor" = true ∧
    x.defeats "66.12(2)" = false ∧
    x.defeats "66.32(1)" = false ∧
    x.invoked "A consumer debtor may make a consumer proposal, subject to 66.12(2) and s. 66.32(1)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_66_12_1, and_assoc]

end rule_BIA_66_12_1

namespace rule_BIA_66_12_1_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_66_12_1_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the administrator" = true ∧
    x.premise "The circumstances are those specified in the Superintendent's directives" = true ∧
    x.premise "The proposals could reasonably be dealt with together because of the debtors' financial relationship" = true ∧
    x.invoked "Two or more consumer proposals may, in circumstances set by Superintendent's directives, be dealt with as one where the debtors' financial relationship makes that reasonable." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_66_12_1_1, and_assoc]

end rule_BIA_66_12_1_1

namespace rule_BIA_66_12_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_66_12_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a consumer debtor" = true ∧
    x.premise "A Division I notice of intention or proposal has been filed" = true ∧
    x.premise "The trustee under it has not been discharged" = true ∧
    x.performed "A consumer debtor who has filed a Division I notice of intention or proposal may not make a consumer proposal until the trustee under it has been discharged." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_66_12_2, and_assoc]

end rule_BIA_66_12_2

namespace rule_BIA_66_12_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_66_12_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a consumer debtor" = true ∧
    x.performed "A consumer proposal must be made to the creditors generally." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_66_12_3, and_assoc]

end rule_BIA_66_12_3

namespace rule_BIA_66_12_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_66_12_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a creditor" = true ∧
    x.defeats "124" = false ∧
    x.invoked "Any creditor may respond to a consumer proposal by filing a proof of claim with the administrator in the manner of ss. 124 to 126 (unsecured) or ss. 124 to 134 (secured). Those sections are encoded by block bia-claims-priorities." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_66_12_4, and_assoc]

end rule_BIA_66_12_4

namespace rule_BIA_66_12_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_66_12_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a consumer debtor" = true ∧
    x.performed "A consumer proposal must provide that its performance is completed within five years." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_66_12_5, and_assoc]

end rule_BIA_66_12_5

namespace rule_BIA_66_12_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_66_12_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a consumer debtor" = true ∧
    x.performed "A consumer proposal must provide (a) for paying, in priority to other claims, all claims directed to be paid in priority in the distribution of the debtor's property; (b) for paying all prescribed fees and expenses of the administrator and of any person giving counselling under s. 66.13(2)(b); and (c) for the manner of distributing dividends. What is prescribed (General Rules) is not encoded." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_66_12_6, and_assoc]

end rule_BIA_66_12_6

namespace rule_BIA_66_13_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_66_13_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a consumer debtor" = true ∧
    x.premise "The consumer debtor wishes to make a consumer proposal" = true ∧
    x.performed "A consumer debtor who wishes to make a consumer proposal begins proceedings by (a) obtaining an administrator's help in preparing it; and (b) giving the administrator the prescribed information on its current financial situation. What is prescribed (General Rules) is not encoded." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_66_13_1, and_assoc]

end rule_BIA_66_13_1

namespace rule_BIA_66_13_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_66_13_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the administrator" = true ∧
    x.premise "The administrator has agreed to assist the consumer debtor" = true ∧
    x.defeats "66.13(3)" = false ∧
    x.performed "An administrator who agrees to help a consumer debtor must (a) investigate the debtor's property and financial affairs well enough to assess with reasonable accuracy its financial situation and the cause of its insolvency; (b) provide or arrange counselling under the Superintendent's directives under s. 5(4)(b); (c) prepare the consumer proposal in the prescribed form; and (d) subject to 66.13(3), file with the official receiver a copy of the proposal signed by the debtor and the prescribed statement of affairs. What is prescribed (General Rules) is not encoded." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_66_13_2, and_assoc]

end rule_BIA_66_13_2

namespace rule_BIA_66_13_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_66_13_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the administrator" = true ∧
    x.premise "The administrator has reason to believe the debtor is ineligible, or that ss. 66.12 or 66.13 were not complied with" = true ∧
    x.performed "The administrator must not file a consumer proposal if it has reason to believe that (a) the debtor is not eligible to make one; or (b) something required by s. 66.13 or 66.12 has not been complied with." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_66_13_3, and_assoc]

end rule_BIA_66_13_3

namespace rule_BIA_66_13_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_66_13_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the administrator" = true ∧
    x.premise "After filing, the administrator determines the debtor was not eligible" = true ∧
    x.performed "If, after filing, the administrator determines the debtor was not eligible, it must at once inform the creditors and the official receiver; the consumer proposal is not invalid by reason only of the ineligibility." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_66_13_4, and_assoc]

end rule_BIA_66_13_4

namespace rule_BIA_66_14

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_66_14 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the administrator" = true ∧
    x.premise "Within 10 days after filing the consumer proposal" = true ∧
    x.premise "The creditor list covers claims exceeding $250" = true ∧
    x.performed "Within 10 days after filing a consumer proposal, the administrator must (a) file with the official receiver a report on its investigation, its opinion whether the proposal is reasonable and fair to the debtor and the creditors and whether the debtor can perform it, and a list of creditors with claims over $250; and (b) send every known creditor the proposal, the statement of affairs, the report, a proof of claim form and a statement that a meeting will be called only if s. 66.15 requires it and a court review only if requested under s. 66.22(1). What is prescribed (General Rules) is not encoded." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_66_14, and_assoc]

end rule_BIA_66_14

namespace rule_BIA_66_15_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_66_15_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the official receiver" = true ∧
    x.premise "Within 45 days after the filing" = true ∧
    x.invoked "The official receiver may, at any time within 45 days after the consumer proposal is filed, direct the administrator to call a meeting of creditors." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_66_15_1, and_assoc]

end rule_BIA_66_15_1

namespace rule_BIA_66_15_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_66_15_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the administrator" = true ∧
    x.premise "The official receiver directed it, or creditors with at least 25 per cent in value of the proven claims requested it by the end of the 45 days" = true ∧
    x.performed "The administrator must call a meeting of creditors (a) at once when directed by the official receiver; or (b) at the end of the 45-day period if creditors with at least 25 per cent in value of the proven claims have asked for one; the meeting must be held within 21 days after it is called. The formula gives the 25 per cent threshold." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_66_15_2, and_assoc]

end rule_BIA_66_15_2

namespace rule_BIA_66_15_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_66_15_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the administrator" = true ∧
    x.premise "At least 10 days before the meeting" = true ∧
    x.performed "At least 10 days before the meeting, the administrator must send the consumer debtor, every known creditor and the official receiver a notice of its time and place, a proxy form and other prescribed information. What is prescribed (General Rules) is not encoded." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_66_15_3, and_assoc]

end rule_BIA_66_15_3

namespace rule_BIA_66_16_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_66_16_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the official receiver" = true ∧
    x.performed "The official receiver or its nominee chairs a meeting under s. 66.15 or 66.37 and decides any questions or disputes at it; any creditor may appeal a decision to the court." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_66_16_1, and_assoc]

end rule_BIA_66_16_1

namespace rule_BIA_66_16_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_66_16_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the chair of the meeting" = true ∧
    x.premise "The creditors require it by ordinary resolution" = true ∧
    x.performed "Where the creditors so require by ordinary resolution, the meeting must be adjourned to a time and place the chair fixes (a) for further appraisal and investigation of the consumer debtor's affairs and property; or (b) for examination under oath of the debtor or another knowledgeable person. Transcribed testimony is placed before the adjourned meeting and may be read in court on any application to approve the consumer proposal." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_66_16_2, and_assoc]

end rule_BIA_66_16_2

namespace rule_BIA_66_17_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_66_17_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a creditor" = true ∧
    x.premise "The creditor has proved a claim" = true ∧
    x.invoked "Any creditor who has proved a claim may indicate assent or dissent to the administrator at or before a meeting, or before the 45-day period after filing expires. What is prescribed (General Rules) is not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_66_17_1, and_assoc]

end rule_BIA_66_17_1

namespace rule_BIA_66_17_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_66_17_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The assent or dissent was received at or before the meeting" = true ∧
    x.premise "It has not been rescinded" = true ∧
    x.candidate "Unless rescinded, an assent or dissent received by the administrator at or before a meeting has effect as if the creditor had been present and voted." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_66_17_2, and_assoc]

end rule_BIA_66_17_2

namespace rule_BIA_66_18_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_66_18_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The 45-day period after filing has ended" = true ∧
    x.premise "No obligation to call a meeting has arisen under 66.15(2)" = true ∧
    x.candidate "If, when the 45-day period after filing ends, no obligation has arisen under 66.15(2) to call a meeting, the consumer proposal is deemed accepted by the creditors." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_66_18_1, and_assoc]

end rule_BIA_66_18_1

namespace rule_BIA_66_18_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_66_18_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "No quorum at the meeting" = true ∧
    x.candidate "If there is no quorum at a meeting of creditors, the consumer proposal is deemed accepted by the creditors." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_66_18_2, and_assoc]

end rule_BIA_66_18_2

namespace rule_BIA_66_19_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_66_19_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the creditors" = true ∧
    x.defeats "secured creditors" = false ∧
    x.invoked "At a meeting, the creditors may by ordinary resolution, all voting as one class, accept or refuse the consumer proposal as filed or as altered, subject to the rights of secured creditors." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_66_19_1, and_assoc]

end rule_BIA_66_19_1

namespace rule_BIA_66_19_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_66_19_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a creditor related to the consumer debtor" = true ∧
    x.premise "The creditor is related to the consumer debtor" = true ∧
    x.performed "A creditor related to the consumer debtor may vote against, but not for, acceptance of the consumer proposal. Related persons (s. 4) are not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_66_19_2, and_assoc]

end rule_BIA_66_19_2

namespace rule_BIA_66_19_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_66_19_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the administrator" = true ∧
    x.premise "The administrator is also a creditor" = true ∧
    x.performed "The administrator, as a creditor, may not vote on the consumer proposal." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_66_19_3, and_assoc]

end rule_BIA_66_19_3

namespace rule_BIA_66_2_supervision

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_66_2_supervision x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the creditors" = true ∧
    x.premise "The consumer debtor consents" = true ∧
    x.invoked "The creditors, with the consumer debtor's consent, may include terms on the supervision of the debtor's affairs in the consumer proposal as they deem advisable." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_66_2_supervision, and_assoc]

end rule_BIA_66_2_supervision

namespace rule_BIA_66_21

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_66_21 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the creditors" = true ∧
    x.premise "No more than three inspectors" = true ∧
    x.invoked "The creditors may appoint up to three inspectors of the consumer debtor's estate, with an inspector's powers under the Act subject to any extension or restriction in the consumer proposal." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_66_21, and_assoc]

end rule_BIA_66_21

namespace rule_BIA_66_22_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_66_22_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the administrator" = true ∧
    x.premise "The consumer proposal is accepted or deemed accepted" = true ∧
    x.premise "The official receiver or an interested party requests a review within 15 days" = true ∧
    x.performed "Where a consumer proposal is accepted or deemed accepted, the administrator must at once apply to the court for a review if the official receiver or another interested party asks within 15 days after the acceptance or deemed acceptance." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_66_22_1, and_assoc]

end rule_BIA_66_22_1

namespace rule_BIA_66_22_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_66_22_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Fifteen days have passed since acceptance or deemed acceptance" = true ∧
    x.premise "No review was requested under 66.22(1)" = true ∧
    x.candidate "If, at the end of the fifteenth day after acceptance or deemed acceptance, no obligation has arisen under 66.22(1) to apply to the court, the consumer proposal is deemed approved by the court." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_66_22_2, and_assoc]

end rule_BIA_66_22_2

namespace rule_BIA_66_23

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_66_23 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the administrator" = true ∧
    x.premise "The administrator has applied under 66.22(1)" = true ∧
    x.performed "On applying under 66.22(1), the administrator must (a) send notice of the hearing at least 15 days before it to the consumer debtor, every creditor who has proved a claim and the official receiver; (b) send the official receiver a copy of its report at least 10 days before the hearing; and (c) file with the court, at least 2 days before the hearing, a report on the consumer proposal and the debtor's conduct. What is prescribed (General Rules) is not encoded." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_66_23, and_assoc]

end rule_BIA_66_23

namespace rule_BIA_66_24_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_66_24_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the court" = true ∧
    x.premise "Before approving the consumer proposal" = true ∧
    x.performed "Before approving the consumer proposal, the court must hear the administrator's report and the official receiver, the administrator, the consumer debtor, any opposing, objecting or dissenting creditor or other interested party, and any further evidence it requires." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_66_24_1, and_assoc]

end rule_BIA_66_24_1

namespace rule_BIA_66_24_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_66_24_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the court" = true ∧
    x.premise "The terms are not reasonable, or not fair to the consumer debtor and the creditors" = true ∧
    x.performed "The court must refuse to approve the consumer proposal if it considers its terms not reasonable or not fair to the consumer debtor and the creditors." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_66_24_2, and_assoc]

end rule_BIA_66_24_2

namespace rule_BIA_66_24_2_may

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_66_24_2_may x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the court" = true ∧
    x.premise "An offence under ss. 198 to 200, or ineligibility at filing, is established" = true ∧
    x.invoked "The court may refuse to approve the consumer proposal whenever it is established that the consumer debtor (a) committed an offence under ss. 198 to 200; or (b) was not eligible to make a consumer proposal when it was filed." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_66_24_2_may, and_assoc]

end rule_BIA_66_24_2_may

namespace rule_BIA_66_24_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_66_24_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the court" = true ∧
    x.premise "The consumer proposal does not comply with s. 66.12(5) and (6)" = true ∧
    x.performed "The court must refuse to approve a consumer proposal that does not comply with s. 66.12(5) and (6)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_66_24_3, and_assoc]

end rule_BIA_66_24_3

namespace rule_BIA_66_24_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_66_24_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the court" = true ∧
    x.defeats "66.24(1)" = false ∧
    x.defeats "66.24(2)" = false ∧
    x.defeats "66.24(3)" = false ∧
    x.invoked "Subject to 66.24(1) to (3), the court may either approve or refuse to approve the consumer proposal." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_66_24_4, and_assoc]

end rule_BIA_66_24_4

namespace rule_BIA_66_25

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_66_25 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a consumer debtor" = true ∧
    x.premise "Before deemed approval, or before the court's decision on a requested review" = true ∧
    x.invoked "A consumer debtor may withdraw a consumer proposal (a) at any time before its deemed approval under 66.22(2), where no court review is requested; or (b) where a review is requested, at any time before the court approves or refuses it under s. 66.24." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_66_25, and_assoc]

end rule_BIA_66_25

namespace rule_BIA_66_251

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_66_251 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the administrator" = true ∧
    x.premise "The proposal is approved or deemed approved" = true ∧
    x.premise "It does not provide for distributions at least once every three months" = true ∧
    x.premise "The change could jeopardize the debtor's ability to perform" = true ∧
    x.performed "Where a proposal is approved or deemed approved and does not provide for distributing available moneys at least once every three months, the administrator, on learning of a change in the consumer debtor's circumstances that it concludes (after consulting the debtor where practicable) could jeopardize the debtor's ability to meet the proposal, must at once notify the official receiver and every known creditor in writing." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_66_251, and_assoc]

end rule_BIA_66_251

namespace rule_BIA_66_26_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_66_26_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the administrator" = true ∧
    x.performed "All moneys payable under the consumer proposal are paid to the administrator, who, after paying the fees and expenses in s. 66.12(6)(b), must distribute available moneys to the creditors as the proposal provides." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_66_26_1, and_assoc]

end rule_BIA_66_26_1

namespace rule_BIA_66_26_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_66_26_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the administrator" = true ∧
    x.premise "The circumstances are those specified in the Superintendent's directives" = true ∧
    x.premise "The Superintendent approves" = true ∧
    x.invoked "In circumstances set by Superintendent's directives and with the Superintendent's approval, the administrator may deposit all moneys relating to the administration of consumer proposals in a single trust account." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_66_26_2, and_assoc]

end rule_BIA_66_26_2

namespace rule_BIA_66_26_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_66_26_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "147" = false ∧
    x.candidate "Section 147 (the levy) applies, with the necessary modifications, to all distributions by the administrator under 66.26(1). Section 147 is encoded by block bia-claims-priorities." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_66_26_3, and_assoc]

end rule_BIA_66_26_3

namespace rule_BIA_66_27

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_66_27 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the administrator" = true ∧
    x.premise "The consumer proposal was refused by the creditors or the court, or withdrawn" = true ∧
    x.performed "Within 5 days after (a) refusal of a consumer proposal by the creditors, (b) refusal by the court, or (c) withdrawal by the consumer debtor, the administrator must notify the consumer debtor, every known creditor and the official receiver. What is prescribed (General Rules) is not encoded." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_66_27, and_assoc]

end rule_BIA_66_27

namespace rule_BIA_66_28_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_66_28_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Creditors' claims under a consumer proposal are determined as at the filing of the consumer proposal." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_66_28_1, and_assoc]

end rule_BIA_66_28_1

namespace rule_BIA_66_28_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_66_28_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The consumer proposal is accepted or deemed accepted, and approved or deemed approved" = true ∧
    x.defeats "66.28(2.1)" = false ∧
    x.candidate "Subject to 66.28(2.1), a consumer proposal accepted or deemed accepted and approved or deemed approved binds creditors for (a) all unsecured claims; and (b) secured claims for which proofs of claim were filed under ss. 124 to 134." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_66_28_2, and_assoc]

end rule_BIA_66_28_2

namespace rule_BIA_66_28_2_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_66_28_2_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the consumer debtor" = true ∧
    x.premise "The debt or liability is one referred to in s. 178(1)" = true ∧
    x.premise "The proposal does not explicitly compromise it, or that creditor did not vote to accept" = true ∧
    x.defeats "liability for a debt or liability referred to in s. 178(1)" = false ∧
    x.candidate "An accepted and approved consumer proposal does not release the consumer debtor from a debt or liability in s. 178(1) unless the proposal explicitly provides for compromising it and the creditor concerned voted to accept. Section 178 is encoded by block bia-discharge." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_66_28_2_1, and_assoc]

end rule_BIA_66_28_2_1

namespace rule_BIA_66_28_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_66_28_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a creditor" = true ∧
    x.defeats "the liability of any person who would not be released by the consumer debtor's discharge" = false ∧
    x.candidate "A creditor's acceptance of a consumer proposal does not release any person who would not be released by the consumer debtor's discharge." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_66_28_3, and_assoc]

end rule_BIA_66_28_3

namespace rule_BIA_66_29_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_66_29_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the administrator" = true ∧
    x.premise "The consumer proposal is approved or deemed approved" = true ∧
    x.premise "The administrator believes on reasonable grounds the debtor owns land or other valuable property" = true ∧
    x.invoked "If a consumer proposal is approved or deemed approved, the administrator may, if it believes on reasonable grounds that the debtor owns land or other valuable property, issue a certificate for the proposal and file it wherever a certificate of judgment, writ of seizure and sale or similar document may be filed, or a legal hypothec of judgment creditors registered." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_66_29_1, and_assoc]

end rule_BIA_66_29_1

namespace rule_BIA_66_29_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_66_29_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The certificate has been filed" = true ∧
    x.premise "The proposal is not yet fully performed" = true ∧
    x.candidate "A certificate filed under 66.29(1) operates as a certificate of judgment, writ of execution or legal hypothec of judgment creditors until the proposal is fully performed." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_66_29_2, and_assoc]

end rule_BIA_66_29_2

namespace rule_BIA_66_3_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_66_3_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the court" = true ∧
    x.premise "Default, ineligibility at filing, injustice or undue delay, or fraud" = true ∧
    x.premise "An application is made" = true ∧
    x.invoked "Where a provision of a consumer proposal is in default, or it appears to the court that (a) the debtor was not eligible when the proposal was filed, (b) the proposal cannot continue without injustice or undue delay, or (c) court approval was obtained by fraud, the court may, on application and with the notice it directs, annul the consumer proposal." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_66_3_1, and_assoc]

end rule_BIA_66_3_1

namespace rule_BIA_66_3_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_66_3_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "An annulment order has been made" = true ∧
    x.defeats "the validity of any sale, disposition of property or payment duly made, or anything duly done under the consumer proposal" = false ∧
    x.candidate "An annulment order is without prejudice to any sale, disposition, payment or other thing duly done under the consumer proposal, and a guarantee given under it stays in force on its terms." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_66_3_2, and_assoc]

end rule_BIA_66_3_2

namespace rule_BIA_66_3_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_66_3_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the court" = true ∧
    x.premise "The consumer debtor is afterwards convicted of an offence under the Act" = true ∧
    x.premise "The administrator or a creditor requests the annulment" = true ∧
    x.invoked "Although accepted or approved, a consumer proposal may be annulled by court order at the request of the administrator or any creditor whenever the consumer debtor is afterwards convicted of an offence under the Act." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_66_3_3, and_assoc]

end rule_BIA_66_3_3

namespace rule_BIA_66_3_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_66_3_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the administrator" = true ∧
    x.premise "The consumer debtor is not a bankrupt" = true ∧
    x.premise "The consumer proposal has been annulled under s. 66.3" = true ∧
    x.performed "Where the consumer proposal of a consumer debtor who is not a bankrupt is annulled under s. 66.3, the administrator must at once inform the creditors and file a report with the official receiver. What is prescribed (General Rules) is not encoded." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_66_3_4, and_assoc]

end rule_BIA_66_3_4

namespace rule_BIA_66_3_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_66_3_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The consumer proposal was made by a bankrupt" = true ∧
    x.premise "It is annulled" = true ∧
    x.candidate "Where a consumer proposal made by a bankrupt is annulled, (a) the consumer debtor is deemed to have made an assignment on the annulment, and the order must say so; (b) the trustee who is administrator must, within 5 days after the order, send notice of the s. 102 meeting, where the creditors may by ordinary resolution, despite s. 14, affirm the trustee or appoint another; and (c) the trustee must at once file a report with the official receiver, who must issue a certificate of assignment with the same effect as an assignment under s. 49. What is prescribed (General Rules) is not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_66_3_5, and_assoc]

end rule_BIA_66_3_5

namespace rule_BIA_66_31_1_a

abbrev CaseFacts := Findings (InsolvencyMatter)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.BiaProposals.rule_BIA_66_31_1_a.insolvencyCond.any (evalInsolvencyCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_66_31_1_a x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The court has not ordered otherwise" = true ∧
    x.premise "No amendment has been filed" = true ∧
    x.premise "Payments are monthly or more frequent" = true ∧
    x.premise "The amount in default is equal to or more than three payments" = true ∧
    x.candidate "Unless the court has ordered otherwise or an amendment has been filed, a consumer proposal with payments monthly or more often is deemed annulled on the day the consumer debtor is in default for an amount equal to or more than three payments. The formula gives that default amount where the payments are equal; with unequal instalments the three payments are summed as scheduled." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_66_31_1_a, and_assoc]

end rule_BIA_66_31_1_a

namespace rule_BIA_66_31_1_b

abbrev CaseFacts := Findings (InsolvencyMatter)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.BiaProposals.rule_BIA_66_31_1_b.insolvencyCond.any (evalInsolvencyCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_66_31_1_b x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The court has not ordered otherwise" = true ∧
    x.premise "No amendment has been filed" = true ∧
    x.premise "Payments are less frequent than monthly" = true ∧
    x.premise "Three months have passed since a default on any payment" = true ∧
    x.candidate "Unless the court has ordered otherwise or an amendment has been filed, a consumer proposal with payments less often than monthly is deemed annulled three months after the day the consumer debtor defaults on any payment." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_66_31_1_b, and_assoc]

end rule_BIA_66_31_1_b

namespace rule_BIA_66_31_2

abbrev CaseFacts := Findings (InsolvencyMatter)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.BiaProposals.rule_BIA_66_31_2.insolvencyCond.any (evalInsolvencyCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_66_31_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "An amendment was filed before the deemed annulment" = true ∧
    x.premise "It is withdrawn or refused" = true ∧
    x.candidate "If an amendment filed before a deemed annulment under 66.31(1) is withdrawn or refused by the creditors or the court, the consumer proposal is deemed annulled when the amendment is withdrawn or refused." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_66_31_2, and_assoc]

end rule_BIA_66_31_2

namespace rule_BIA_66_31_3

abbrev CaseFacts := Findings (InsolvencyMatter)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.BiaProposals.rule_BIA_66_31_3.insolvencyCond.any (evalInsolvencyCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_66_31_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the administrator" = true ∧
    x.premise "The consumer proposal is deemed annulled" = true ∧
    x.performed "Without delay after a deemed annulment, the administrator must (a) file a report with the official receiver; and (b) notify the creditors. What is prescribed (General Rules) is not encoded." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_66_31_3, and_assoc]

end rule_BIA_66_31_3

namespace rule_BIA_66_31_4

abbrev CaseFacts := Findings (InsolvencyMatter)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.BiaProposals.rule_BIA_66_31_4.insolvencyCond.any (evalInsolvencyCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_66_31_4 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The consumer proposal was made by a bankrupt" = true ∧
    x.premise "It is deemed annulled" = true ∧
    x.candidate "If a consumer proposal made by a bankrupt is deemed annulled, (a) the consumer debtor is deemed to have made an assignment on that day; (b) the trustee who is administrator must, within 5 days, send notice of the s. 102 meeting, where the creditors may by ordinary resolution, despite s. 14, affirm the trustee or appoint another; and (c) the trustee must file a report without delay and the official receiver must issue a certificate of assignment with the same effect as an assignment under s. 49. What is prescribed (General Rules) is not encoded." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_66_31_4, and_assoc]

end rule_BIA_66_31_4

namespace rule_BIA_66_31_5

abbrev CaseFacts := Findings (InsolvencyMatter)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.BiaProposals.rule_BIA_66_31_5.insolvencyCond.any (evalInsolvencyCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_66_31_5 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The consumer proposal is deemed annulled" = true ∧
    x.defeats "the validity of any sale or disposition of property or payment duly made, or anything duly done under the consumer proposal" = false ∧
    x.candidate "A deemed annulment does not prejudice any sale, disposition, payment or other thing duly done under the consumer proposal, and a guarantee given under it stays in force on its terms." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_66_31_5, and_assoc]

end rule_BIA_66_31_5

namespace rule_BIA_66_31_6

abbrev CaseFacts := Findings (InsolvencyMatter)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.BiaProposals.rule_BIA_66_31_6.insolvencyCond.any (evalInsolvencyCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_66_31_6 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the administrator" = true ∧
    x.premise "The consumer debtor is not a bankrupt" = true ∧
    x.premise "The notice is sent within 30 days (or the prescribed number) after the deemed annulment" = true ∧
    x.invoked "After a deemed annulment of a consumer proposal made by someone other than a bankrupt, the administrator may, if it considers it appropriate and with notice to the official receiver, send the creditors, within 30 days (or a prescribed number) after the deemed annulment, a notice that the proposal will be revived automatically 60 days (or a prescribed number) after the deemed annulment unless a creditor files a notice of objection. What is prescribed (General Rules) is not encoded." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_66_31_6, and_assoc]

end rule_BIA_66_31_6

namespace rule_BIA_66_31_7

abbrev CaseFacts := Findings (InsolvencyMatter)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.BiaProposals.rule_BIA_66_31_7.insolvencyCond.any (evalInsolvencyCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_66_31_7 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The administrator sent the 66.31(6) notice" = true ∧
    x.premise "No notice of objection was filed in the period" = true ∧
    x.candidate "If the administrator sent the notice and no notice of objection is filed in the 66.31(6) period, the consumer proposal is revived automatically when that period ends." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_66_31_7, and_assoc]

end rule_BIA_66_31_7

namespace rule_BIA_66_31_8

abbrev CaseFacts := Findings (InsolvencyMatter)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.BiaProposals.rule_BIA_66_31_8.insolvencyCond.any (evalInsolvencyCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_66_31_8 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the administrator" = true ∧
    x.premise "A notice of objection was filed in the period" = true ∧
    x.performed "If a notice of objection is filed in the 66.31(6) period, the administrator must without delay notify the official receiver and each creditor that the proposal will not be revived automatically. What is prescribed (General Rules) is not encoded." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_66_31_8, and_assoc]

end rule_BIA_66_31_8

namespace rule_BIA_66_31_9

abbrev CaseFacts := Findings (InsolvencyMatter)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.BiaProposals.rule_BIA_66_31_9.insolvencyCond.any (evalInsolvencyCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_66_31_9 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the court" = true ∧
    x.premise "The consumer debtor is not a bankrupt" = true ∧
    x.premise "The consumer proposal was deemed annulled" = true ∧
    x.invoked "The administrator may at any time apply to the court, with notice to the official receiver and the creditors, to revive a deemed-annulled consumer proposal of a debtor who is not a bankrupt, and the court may revive it on terms it considers appropriate." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_66_31_9, and_assoc]

end rule_BIA_66_31_9

namespace rule_BIA_66_31_10

abbrev CaseFacts := Findings (InsolvencyMatter)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.BiaProposals.rule_BIA_66_31_10.insolvencyCond.any (evalInsolvencyCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_66_31_10 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the administrator" = true ∧
    x.premise "The consumer proposal is revived" = true ∧
    x.performed "Without delay after a revival, the administrator must (a) file a report with the official receiver; and (b) notify the creditors. What is prescribed (General Rules) is not encoded." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_66_31_10, and_assoc]

end rule_BIA_66_31_10

namespace rule_BIA_66_31_11

abbrev CaseFacts := Findings (InsolvencyMatter)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.BiaProposals.rule_BIA_66_31_11.insolvencyCond.any (evalInsolvencyCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_66_31_11 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The consumer proposal is revived" = true ∧
    x.defeats "anything duly done by a creditor under rights revived by 66.32(2) before the revival" = false ∧
    x.candidate "A revival does not prejudice anything duly done, between the deemed annulment and the revival, by a creditor exercising rights revived by s. 66.32(2)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_66_31_11, and_assoc]

end rule_BIA_66_31_11

namespace rule_BIA_66_32_1

abbrev CaseFacts := Findings (InsolvencyMatter)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.BiaProposals.rule_BIA_66_32_1.insolvencyCond.any (evalInsolvencyCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_66_32_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a consumer debtor" = true ∧
    x.premise "The consumer proposal is annulled or deemed annulled" = true ∧
    x.premise "The court has not ordered otherwise" = true ∧
    x.premise "Not all proved and accepted claims are paid in full or extinguished under s. 178(2)" = true ∧
    x.defeats "69" = false ∧
    x.defeats "69.1" = false ∧
    x.defeats "69.2" = false ∧
    x.performed "Unless the court orders otherwise, where a consumer proposal is annulled or deemed annulled, the consumer debtor (a) may not make another consumer proposal, and (b) is not entitled to the stays in ss. 69 to 69.2, until all claims proved and accepted are paid in full or extinguished under s. 178(2)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_66_32_1, and_assoc]

end rule_BIA_66_32_1

namespace rule_BIA_66_32_2

abbrev CaseFacts := Findings (InsolvencyMatter)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.BiaProposals.rule_BIA_66_32_2.insolvencyCond.any (evalInsolvencyCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_66_32_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The consumer proposal is annulled or deemed annulled" = true ∧
    x.candidate "Where a consumer proposal is annulled or deemed annulled, the creditors' rights revive for the amount of their claims less any dividends received. The formula floors the revived amount at zero." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_66_32_2, and_assoc]

end rule_BIA_66_32_2

namespace rule_BIA_66_34_1

abbrev CaseFacts := Findings (InsolvencyMatter)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.BiaProposals.rule_BIA_66_34_1.insolvencyCond.any (evalInsolvencyCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_66_34_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "any person" = true ∧
    x.premise "A consumer proposal has been filed" = true ∧
    x.premise "The only reason is the insolvency or the filing" = true ∧
    x.premise "The proposal has not been withdrawn, refused, annulled or deemed annulled" = true ∧
    x.performed "Once a consumer proposal has been filed, no person may terminate or amend an agreement with the consumer debtor (including a security agreement), or claim an accelerated payment or forfeiture of the term, by reason only that (a) the debtor is insolvent or (b) the proposal was filed, until the proposal is withdrawn, refused by the creditors or the court, annulled or deemed annulled." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_66_34_1, and_assoc]

end rule_BIA_66_34_1

namespace rule_BIA_66_34_2

abbrev CaseFacts := Findings (InsolvencyMatter)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.BiaProposals.rule_BIA_66_34_2.insolvencyCond.any (evalInsolvencyCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_66_34_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The agreement is a lease" = true ∧
    x.candidate "For a lease, 66.34(1) also bars acting by reason only that (c) the consumer debtor has not paid rent for a period before the filing of the consumer proposal." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_66_34_2, and_assoc]

end rule_BIA_66_34_2

namespace rule_BIA_66_34_3

abbrev CaseFacts := Findings (InsolvencyMatter)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.BiaProposals.rule_BIA_66_34_3.insolvencyCond.any (evalInsolvencyCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_66_34_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a public utility" = true ∧
    x.premise "A consumer proposal has been filed" = true ∧
    x.premise "The only reason is the insolvency, the filing, or non-payment for services or material provided before the filing" = true ∧
    x.premise "The proposal has not been withdrawn, refused, annulled or deemed annulled" = true ∧
    x.performed "Once a consumer proposal has been filed, no public utility may discontinue service to the consumer debtor by reason only that (a) it is insolvent, (b) the proposal was filed, or (c) it has not paid for services or material provided before the filing, until the proposal is withdrawn, refused, annulled or deemed annulled." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_66_34_3, and_assoc]

end rule_BIA_66_34_3

namespace rule_BIA_66_34_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_66_34_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "66.34(1)" = false ∧
    x.defeats "66.34(2)" = false ∧
    x.defeats "66.34(3)" = false ∧
    x.candidate "Subsections 66.34(1) to (3) do not (a) prohibit requiring cash payment for goods, services, use of leased property or other consideration provided after the filing; or (b) require any further advance of money or credit." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_66_34_4, and_assoc]

end rule_BIA_66_34_4

namespace rule_BIA_66_34_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_66_34_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "any person" = true ∧
    x.performed "Any provision of an agreement that provides for or permits anything that in substance is contrary to 66.34(1) to (3) is of no force or effect." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_66_34_5, and_assoc]

end rule_BIA_66_34_5

namespace rule_BIA_66_34_6

abbrev CaseFacts := Findings (InsolvencyMatter)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.BiaProposals.rule_BIA_66_34_6.insolvencyCond.any (evalInsolvencyCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_66_34_6 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the court" = true ∧
    x.premise "The applicant shows the section would likely cause it significant financial hardship" = true ∧
    x.defeats "66.34(1)" = false ∧
    x.defeats "66.34(2)" = false ∧
    x.defeats "66.34(3)" = false ∧
    x.invoked "On application by a party to an agreement or a public utility, the court may declare that s. 66.34 does not apply, or applies only to the extent declared, if the applicant shows its operation would likely cause it significant financial hardship." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_66_34_6, and_assoc]

end rule_BIA_66_34_6

namespace rule_BIA_66_34_7

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_66_34_7 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a party to an eligible financial contract" = true ∧
    x.defeats "66.34(1)" = false ∧
    x.candidate "Subsection 66.34(1) does not apply to an eligible financial contract." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_66_34_7, and_assoc]

end rule_BIA_66_34_7

namespace rule_BIA_66_34_8

abbrev CaseFacts := Findings (InsolvencyMatter)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.BiaProposals.rule_BIA_66_34_8.insolvencyCond.any (evalInsolvencyCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_66_34_8 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a party to an eligible financial contract" = true ∧
    x.premise "The contract was entered into before the filing" = true ∧
    x.premise "It is terminated on or after the filing" = true ∧
    x.premise "The action is in accordance with the contract" = true ∧
    x.invoked "Despite s. 69.2, for an eligible financial contract entered into before the filing of a consumer proposal and terminated on or after it, the following are permitted, but only in accordance with the contract: (a) netting, setting off or compensation of obligations; and (b) any dealing with financial collateral, including its sale, foreclosure or (in Quebec) surrender, and setting off or applying its proceeds or value." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_66_34_8, and_assoc]

end rule_BIA_66_34_8

namespace rule_BIA_66_34_9

abbrev CaseFacts := Findings (InsolvencyMatter)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.BiaProposals.rule_BIA_66_34_9.insolvencyCond.any (evalInsolvencyCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_66_34_9 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Net termination values are owed by the consumer debtor under the contract" = true ∧
    x.candidate "If net termination values under such a contract are owed by the consumer debtor to another party, that party is deemed, for s. 69.2(1), a creditor with a claim provable in bankruptcy for those values." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_66_34_9, and_assoc]

end rule_BIA_66_34_9

namespace rule_BIA_66_35_1

abbrev CaseFacts := Findings (InsolvencyMatter)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.BiaProposals.rule_BIA_66_35_1.insolvencyCond.any (evalInsolvencyCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_66_35_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an assignee of wages" = true ∧
    x.premise "The assignment was made before the filing" = true ∧
    x.premise "The wages are earned after the filing" = true ∧
    x.performed "An assignment of existing or future wages made by a consumer debtor before the consumer proposal was filed has no effect on wages earned after the filing." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_66_35_1, and_assoc]

end rule_BIA_66_35_1

namespace rule_BIA_66_35_2

abbrev CaseFacts := Findings (InsolvencyMatter)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.BiaProposals.rule_BIA_66_35_2.insolvencyCond.any (evalInsolvencyCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_66_35_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the administrator" = true ∧
    x.premise "After the consumer proposal is filed" = true ∧
    x.premise "The assignment is for no more than is due under the proposal, unless the debtor agrees" = true ∧
    x.invoked "To ensure compliance with the consumer proposal, the administrator may at any time after filing require and take from the consumer debtor an assignment of any amount, including future wages, payable to the debtor, but not, unless the debtor agrees, for more than is due under the proposal." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_66_35_2, and_assoc]

end rule_BIA_66_35_2

namespace rule_BIA_66_35_3

abbrev CaseFacts := Findings (InsolvencyMatter)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.BiaProposals.rule_BIA_66_35_3.insolvencyCond.any (evalInsolvencyCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_66_35_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Notice of the assignment has not been served on the person owing the amount" = true ∧
    x.candidate "An assignment under 66.35(2) has no effect against a person owing the amount until notice of it is served on that person." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_66_35_3, and_assoc]

end rule_BIA_66_35_3

namespace rule_BIA_66_35_4

abbrev CaseFacts := Findings (InsolvencyMatter)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.BiaProposals.rule_BIA_66_35_4.insolvencyCond.any (evalInsolvencyCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_66_35_4 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The consumer proposal is refused, withdrawn, annulled or deemed annulled" = true ∧
    x.defeats "66.35(1)" = false ∧
    x.defeats "66.35(2)" = false ∧
    x.defeats "66.35(3)" = false ∧
    x.candidate "Section 66.35 ceases to apply when the consumer proposal is refused by the creditors or the court, or is withdrawn, annulled or deemed annulled." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_66_35_4, and_assoc]

end rule_BIA_66_35_4

namespace rule_BIA_66_36

abbrev CaseFacts := Findings (InsolvencyMatter)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.BiaProposals.rule_BIA_66_36.insolvencyCond.any (evalInsolvencyCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_66_36 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an employer" = true ∧
    x.premise "The sole ground is the filing of the consumer proposal" = true ∧
    x.performed "No employer may dismiss, suspend, lay off or otherwise discipline a consumer debtor on the sole ground that a consumer proposal has been filed for that debtor." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_66_36, and_assoc]

end rule_BIA_66_36

namespace rule_BIA_66_37

abbrev CaseFacts := Findings (InsolvencyMatter)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.BiaProposals.rule_BIA_66_37.insolvencyCond.any (evalInsolvencyCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_66_37 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The administrator files an amendment within the stated window" = true ∧
    x.candidate "If the administrator files an amendment to a consumer proposal before its withdrawal, refusal, approval or deemed approval, or after approval and before full performance, annulment or deemed annulment, Division II applies to the proposal and the amended proposal with the necessary modifications, and for that purpose consumer debtor means an individual who is insolvent (the debt limit does not apply)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_66_37, and_assoc]

end rule_BIA_66_37

namespace rule_BIA_66_38_1

abbrev CaseFacts := Findings (InsolvencyMatter)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.BiaProposals.rule_BIA_66_38_1.insolvencyCond.any (evalInsolvencyCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_66_38_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the administrator" = true ∧
    x.premise "The consumer proposal is fully performed" = true ∧
    x.performed "If a consumer proposal is fully performed, the administrator must issue a certificate to that effect to the consumer debtor and the official receiver, subject to 66.38(2). What is prescribed (General Rules) is not encoded." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_66_38_1, and_assoc]

end rule_BIA_66_38_1

namespace rule_BIA_66_38_2

abbrev CaseFacts := Findings (InsolvencyMatter)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.BiaProposals.rule_BIA_66_38_2.insolvencyCond.any (evalInsolvencyCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_66_38_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the administrator" = true ∧
    x.premise "The consumer debtor refused or neglected to receive the counselling" = true ∧
    x.defeats "66.38(1)" = false ∧
    x.candidate "Subsection 66.38(1) does not apply to a consumer debtor who has refused or neglected to receive the counselling provided under s. 66.13(2)(b)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_66_38_2, and_assoc]

end rule_BIA_66_38_2

namespace rule_BIA_66_39

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_66_39 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "The form and content of the administrator's accounts, the procedure for preparing and taxing them, and the procedure for discharging the administrator are as prescribed. What is prescribed (General Rules) is not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_66_39, and_assoc]

end rule_BIA_66_39

namespace rule_BIA_66_4_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_66_4_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "this Act" = false ∧
    x.defeats "Division I of this Part" = false ∧
    x.candidate "All the Act's provisions, except Division I of Part III, apply as far as applicable, with the necessary modifications, to consumer proposals." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_66_4_1, and_assoc]

end rule_BIA_66_4_1

namespace rule_BIA_66_4_2_a

abbrev CaseFacts := Findings (InsolvencyMatter)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.BiaProposals.rule_BIA_66_4_2_a.insolvencyCond.any (evalInsolvencyCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_66_4_2_a x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee acting as administrator" = true ∧
    x.premise "The consumer debtor is a bankrupt" = true ∧
    x.premise "There are inspectors" = true ∧
    x.performed "Where a consumer debtor who is a bankrupt makes a consumer proposal, no further action may be taken on it until the inspectors, if any, have approved it." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_66_4_2_a, and_assoc]

end rule_BIA_66_4_2_a

namespace rule_BIA_66_4_2_b

abbrev CaseFacts := Findings (InsolvencyMatter)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.BiaProposals.rule_BIA_66_4_2_b.insolvencyCond.any (evalInsolvencyCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_66_4_2_b x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a consumer debtor" = true ∧
    x.premise "The consumer debtor is a bankrupt" = true ∧
    x.performed "A bankrupt consumer debtor must have obtained the assistance of a trustee, who acts as administrator of the proposal in its preparation and execution." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_66_4_2_b, and_assoc]

end rule_BIA_66_4_2_b

namespace rule_BIA_66_4_2_c

abbrev CaseFacts := Findings (InsolvencyMatter)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.BiaProposals.rule_BIA_66_4_2_c.insolvencyCond.any (evalInsolvencyCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_66_4_2_c x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The consumer debtor is a bankrupt" = true ∧
    x.defeats "66.28(1)" = false ∧
    x.candidate "For a consumer proposal by a bankrupt, creditors' claims are determined as at the time the consumer debtor became bankrupt, not at the filing of the proposal (s. 66.28(1))." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_66_4_2_c, and_assoc]

end rule_BIA_66_4_2_c

namespace rule_BIA_66_4_2_d

abbrev CaseFacts := Findings (InsolvencyMatter)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.BiaProposals.rule_BIA_66_4_2_d.insolvencyCond.any (evalInsolvencyCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaProposals.rule_BIA_66_4_2_d x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The consumer debtor is a bankrupt" = true ∧
    x.premise "The consumer proposal is approved or deemed approved" = true ∧
    x.premise "The proposal does not provide otherwise" = true ∧
    x.candidate "Approval or deemed approval of a bankrupt's consumer proposal annuls the bankruptcy and revests in the consumer debtor, or another person the court approves, all the trustee's right, title and interest in the debtor's property, unless the proposal provides otherwise." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaProposals.rule_BIA_66_4_2_d, and_assoc]

end rule_BIA_66_4_2_d

end CaLaw.Semantics.NextOtherBiaProposals
