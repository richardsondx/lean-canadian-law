import CaLaw.Rules.BiaClaimsPriorities
import CaLaw.Semantics.NextOther

namespace CaLaw.Semantics.NextOtherBiaClaimsPriorities
open CaLaw.Semantics.NextOther CaLaw.Rules
set_option maxRecDepth 8192
set_option maxHeartbeats 1000000

namespace rule_BIA_102_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_102_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.premise "Within five days after the trustee's appointment" = true ∧
    x.premise "The first meeting is held within the 21-day period following the appointment" = true ∧
    x.defeats "102(1.1)" = false ∧
    x.performed "Subject to 102(1.1), the trustee must inquire into the names and addresses of the bankrupt's creditors and, within five days after appointment, send in the prescribed manner to the bankrupt, every known creditor and the Superintendent a notice in the prescribed form of the bankruptcy and of the first meeting of creditors, to be held within 21 days after the appointment at the office of the official receiver in the bankrupt's locality (or another place the official receiver authorizes). What is prescribed (General Rules) is not encoded." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_102_1, and_assoc]

end rule_BIA_102_1

namespace rule_BIA_102_1_OR

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_102_1_OR x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the official receiver" = true ∧
    x.premise "The official receiver deems it expedient" = true ∧
    x.invoked "The official receiver may, when it deems it expedient, authorize the first meeting to be held at the office of another official receiver or at another place it fixes." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_102_1_OR, and_assoc]

end rule_BIA_102_1_OR

namespace rule_BIA_102_1_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_102_1_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the official receiver" = true ∧
    x.premise "Satisfied the extension is not detrimental to the creditors" = true ∧
    x.premise "Satisfied it is in the general interests of the administration" = true ∧
    x.premise "Up to thirty days only where special circumstances exist" = true ∧
    x.invoked "The official receiver in the bankrupt's locality may extend the period for the first meeting by ten days, or by up to thirty days if special circumstances exist, if satisfied the extension will not be detrimental to the creditors and is in the general interests of the administration of the estate." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_102_1_1, and_assoc]

end rule_BIA_102_1_1

namespace rule_BIA_102_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_102_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.premise "The list covers creditors with claims of $25 or more" = true ∧
    x.performed "With the 102(1) notice the trustee must include a list of creditors with claims of $25 or more and their amounts, with a proof of claim and a proxy in the prescribed form; no name may be inserted in the proxy before it is sent. What is prescribed (General Rules) is not encoded." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_102_2, and_assoc]

end rule_BIA_102_2

namespace rule_BIA_102_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_102_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.premise "The bankrupt is an individual" = true ∧
    x.performed "In the bankruptcy of an individual, the trustee must set out in the notice information on the bankrupt's financial situation and any obligation to make s. 68 payments to the estate. Section 68 is encoded by block bia-surplus-income. What is prescribed (General Rules) is not encoded." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_102_3, and_assoc]

end rule_BIA_102_3

namespace rule_BIA_102_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_102_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.premise "Published not later than five days before the first meeting" = true ∧
    x.performed "The trustee must publish a notice in a local newspaper as soon as possible after the bankruptcy and at least five days before the first meeting. What is prescribed (General Rules) is not encoded." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_102_4, and_assoc]

end rule_BIA_102_4

namespace rule_BIA_102_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_102_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "The purpose of the first meeting is to consider the bankrupt's affairs, affirm the trustee's appointment or substitute another, appoint inspectors and give the trustee directions on the administration of the estate." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_102_5, and_assoc]

end rule_BIA_102_5

namespace rule_BIA_103_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_103_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.premise "Directed by the court, or" = true ∧
    x.premise "Requested in writing by a majority of the inspectors, or" = true ∧
    x.premise "Requested in writing by 25% in number of the creditors holding 25% in value of the proved claims" = true ∧
    x.performed "The trustee may call a meeting of creditors at any time, and must when directed by the court, or when requested in writing by a majority of the inspectors or by 25 per cent in number of the creditors holding 25 per cent in value of the proved claims." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_103_1, and_assoc]

end rule_BIA_103_1

namespace rule_BIA_103_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_103_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a majority of the inspectors" = true ∧
    x.premise "No trustee is available to call a meeting, or the trustee neglected or failed to call one when directed by the inspectors" = true ∧
    x.invoked "A majority of the inspectors may convene a meeting of creditors when no trustee is available to call one, or the trustee neglected or failed to do so when the inspectors directed it." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_103_2, and_assoc]

end rule_BIA_103_2

namespace rule_BIA_104_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_104_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the person calling the meeting (the trustee, or the inspectors under 103(2))" = true ∧
    x.premise "The meeting is not the first meeting" = true ∧
    x.premise "Sent not less than five days before the meeting" = true ∧
    x.performed "Meetings other than the first are called by sending each creditor, at the address in its proof of claim, notice of the time and place with an agenda and a reasonable explanation of each item, at least five days before the meeting. The provision is in the passive; the person calling the meeting carries the duty." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_104_1, and_assoc]

end rule_BIA_104_1

namespace rule_BIA_104_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_104_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.premise "After the first meeting of creditors" = true ∧
    x.premise "The creditor has not proved its claim" = true ∧
    x.defeats "104(1)" = false ∧
    x.candidate "After the first meeting, notice of a meeting or proceeding need be given only to creditors who have proved their claims." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_104_2, and_assoc]

end rule_BIA_104_2

namespace rule_BIA_105_1A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_105_1A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the official receiver or his nominee" = true ∧
    x.premise "At the first meeting of creditors" = true ∧
    x.performed "The official receiver or his nominee shall chair the first meeting of creditors and decide any questions or disputes arising at the meeting." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_105_1A, and_assoc]

end rule_BIA_105_1A

namespace rule_BIA_105_1B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_105_1B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "any creditor" = true ∧
    x.premise "Where the chair makes a decision on any question or dispute arising at the first meeting of creditors" = true ∧
    x.invoked "Any creditor may appeal to the court from any decision of the chair on a question or dispute arising at the first meeting of creditors." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_105_1B, and_assoc]

end rule_BIA_105_1B

namespace rule_BIA_105_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_105_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The meeting is not the first meeting" = true ∧
    x.premise "No other person is appointed by resolution" = true ∧
    x.candidate "At meetings other than the first, the trustee is the chair unless the meeting appoints another person by resolution." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_105_2, and_assoc]

end rule_BIA_105_2

namespace rule_BIA_105_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_105_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the chair" = true ∧
    x.premise "The vote is tied" = true ∧
    x.invoked "The chair of a meeting of creditors has a second or casting vote in case of a tie." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_105_3, and_assoc]

end rule_BIA_105_3

namespace rule_BIA_105_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_105_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the chair" = true ∧
    x.premise "Within a reasonable time after the meeting" = true ∧
    x.performed "The chair must, within a reasonable time after each meeting, have minutes prepared, signed by the chair or the chair of the next meeting and kept with the s. 26 records of the estate. Section 26 is outside the block." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_105_4, and_assoc]

end rule_BIA_105_4

namespace rule_BIA_105_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_105_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Some creditors had not received notice" = true ∧
    x.premise "The court has not ordered otherwise" = true ∧
    x.candidate "Proceedings and resolutions at a meeting of creditors are valid even though some creditors did not receive notice, unless the court orders otherwise." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_105_5, and_assoc]

end rule_BIA_105_5

namespace rule_BIA_106_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_106_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "One creditor entitled to vote, or its representative, is a quorum for a meeting of creditors." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_106_1, and_assoc]

end rule_BIA_106_1

namespace rule_BIA_106_2_a

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_106_2_a x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "No quorum at the first meeting of creditors" = true ∧
    x.candidate "If there is no quorum at the first meeting, the trustee's appointment is deemed confirmed." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_106_2_a, and_assoc]

end rule_BIA_106_2_a

namespace rule_BIA_106_2_b

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_106_2_b x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the chair" = true ∧
    x.premise "No quorum at the first meeting of creditors" = true ∧
    x.performed "If there is no quorum at the first meeting, the chair must adjourn it, to a time and place the chair fixes or without fixing one." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_106_2_b, and_assoc]

end rule_BIA_106_2_b

namespace rule_BIA_106_2_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_106_2_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the chair" = true ∧
    x.premise "No quorum" = true ∧
    x.premise "The meeting is not the first meeting" = true ∧
    x.performed "If there is no quorum at a meeting other than the first, the chair must adjourn it to a time and place the chair fixes." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_106_2_1, and_assoc]

end rule_BIA_106_2_1

namespace rule_BIA_106_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_106_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the chair" = true ∧
    x.premise "The meeting consents" = true ∧
    x.invoked "The chair may, with the meeting's consent, adjourn it from time to time." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_106_3, and_assoc]

end rule_BIA_106_3

namespace rule_BIA_107

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_107 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the court" = true ∧
    x.premise "There is a dispute" = true ∧
    x.defeats "the Act" = false ∧
    x.invoked "Every class of creditors may express its views separately; in a dispute, and subject to the Act, the effect given to them is in the court's discretion." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_107, and_assoc]

end rule_BIA_107

namespace rule_BIA_108_1

abbrev CaseFacts := Findings (ClaimProofCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.BiaClaimsPriorities.rule_BIA_108_1.claimProofCond.any (evalClaimProofCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_108_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the chair" = true ∧
    x.premise "For the purpose of voting only" = true ∧
    x.invoked "The chair may admit or reject a proof of claim for voting, subject to appeal to the court." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_108_1, and_assoc]

end rule_BIA_108_1

namespace rule_BIA_108_2

abbrev CaseFacts := Findings (ClaimProofCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.BiaClaimsPriorities.rule_BIA_108_2.claimProofCond.any (evalClaimProofCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_108_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the chair" = true ∧
    x.premise "For the purpose of voting only" = true ∧
    x.invoked "Despite anything in the Act, the chair may, for voting, accept a letter or printed matter sent by telecommunication as proof of a creditor's claim." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_108_2, and_assoc]

end rule_BIA_108_2

namespace rule_BIA_108_3

abbrev CaseFacts := Findings (ClaimProofCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.BiaClaimsPriorities.rule_BIA_108_3.claimProofCond.any (evalClaimProofCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_108_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the chair" = true ∧
    x.premise "The chair is in doubt whether the proof should be admitted" = true ∧
    x.performed "When in doubt whether to admit a proof, the chair must mark it objected to and let the creditor vote, the vote to be declared invalid if the objection is sustained." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_108_3, and_assoc]

end rule_BIA_108_3

namespace rule_BIA_109_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_109_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person" = true ∧
    x.premise "The person has not duly proved a claim provable in bankruptcy, or" = true ∧
    x.premise "The proof was not filed with the trustee before the time set for the meeting" = true ∧
    x.performed "A person may not vote as a creditor unless it has duly proved a claim provable in bankruptcy and filed the proof with the trustee before the time set for the meeting." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_109_1, and_assoc]

end rule_BIA_109_1

namespace rule_BIA_109_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_109_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a creditor" = true ∧
    x.invoked "A creditor may vote in person or by proxy." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_109_2, and_assoc]

end rule_BIA_109_2

namespace rule_BIA_109_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_109_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The proxy is a letter or printed matter sent by telecommunication" = true ∧
    x.candidate "A proxy is not invalid merely because it is a letter or printed matter sent by telecommunication." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_109_3, and_assoc]

end rule_BIA_109_3

namespace rule_BIA_109_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_109_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a debtor" = true ∧
    x.performed "A debtor may not be appointed proxyholder at a meeting of its own creditors." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_109_4, and_assoc]

end rule_BIA_109_4

namespace rule_BIA_109_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_109_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a corporation" = true ∧
    x.invoked "A corporation may vote by an authorized proxyholder." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_109_5, and_assoc]

end rule_BIA_109_5

namespace rule_BIA_109_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_109_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the chair" = true ∧
    x.premise "The chair is of the opinion the outcome was determined by the vote of a creditor not at arm's length with the debtor" = true ∧
    x.premise "Not at arm's length at any time from one year before the date of the initial bankruptcy event to the date of the bankruptcy" = true ∧
    x.premise "No court order on an application made within 10 days" = true ∧
    x.performed "If the chair thinks the outcome of a vote was decided by a creditor not at arm's length with the debtor at any time from one year before the date of the initial bankruptcy event to the date of the bankruptcy, the chair must redetermine the outcome without that vote; the redetermined outcome stands unless the court, on application within 10 days, includes the vote and determines another outcome. Arm's length and related persons (s. 4) are not encoded. The date of the initial bankruptcy event (s. 2) is not encoded." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_109_6, and_assoc]

end rule_BIA_109_6

namespace rule_BIA_109_6_C

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_109_6_C x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the court" = true ∧
    x.premise "Application made within 10 days after the redetermination" = true ∧
    x.premise "The court considers it appropriate" = true ∧
    x.invoked "On an application made within 10 days after the chair redetermined the outcome under 109(6), the court may, if it considers it appropriate, include the creditor's vote and determine another outcome." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_109_6_C, and_assoc]

end rule_BIA_109_6_C

namespace rule_BIA_110_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_110_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person" = true ∧
    x.premise "The claim was acquired after the date of the bankruptcy" = true ∧
    x.premise "Only part of the claim was acquired" = true ∧
    x.performed "No one may vote on a claim acquired after the date of the bankruptcy unless the entire claim is acquired. Bilingual divergence: EN triggers the cutoff 'after the date of bankruptcy' (date de la faillite, s. 2), whereas FR ('après l’ouverture de la faillite') uses the s. 2 defined French term for 'date of the initial bankruptcy event', reaching back to an earlier assignment, proposal, notice of intention, first bankruptcy application, or CCAA proceeding." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_110_1, and_assoc]

end rule_BIA_110_1

namespace rule_BIA_110_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_110_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person" = true ∧
    x.premise "The person acquired notes, bills or other securities on which it is liable" = true ∧
    x.defeats "110(1)" = false ∧
    x.candidate "110(1) does not apply to persons acquiring notes, bills or other securities on which they are liable." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_110_2, and_assoc]

end rule_BIA_110_2

namespace rule_BIA_111

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_111 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a creditor" = true ∧
    x.premise "The claim is on or secured by a current bill of exchange or promissory note held by the creditor" = true ∧
    x.premise "The creditor is not willing to treat prior parties' liability as security, value it and deduct it for voting" = true ∧
    x.performed "A creditor may not vote on a claim on or secured by a current bill of exchange or promissory note it holds unless it treats the liability of each prior party who is not bankrupt as security, values it and deducts it from its claim for voting (not for dividend)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_111, and_assoc]

end rule_BIA_111

namespace rule_BIA_112

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_112 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a secured creditor" = true ∧
    x.premise "The secured creditor has not surrendered its security" = true ∧
    x.performed "For voting, a secured creditor who does not surrender its security must state in its proof the particulars, date and assessed value of the security, and votes only on the balance due after deducting that value." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_112, and_assoc]

end rule_BIA_112

namespace rule_BIA_113_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_113_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.premise "The trustee is a proxyholder for a creditor" = true ∧
    x.invoked "A trustee who is proxyholder for a creditor may vote as a creditor." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_113_1, and_assoc]

end rule_BIA_113_1

namespace rule_BIA_113_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_113_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee, or the partner, clerk or legal counsel of the trustee, or the clerk of the legal counsel of the trustee" = true ∧
    x.premise "The resolution affects the remuneration or conduct of the trustee" = true ∧
    x.defeats "113(1)" = false ∧
    x.performed "The vote of the trustee, or of its partner, clerk or legal counsel or the counsel's clerk, as proxyholder, is not counted on a resolution affecting the trustee's remuneration or conduct." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_113_2, and_assoc]

end rule_BIA_113_2

namespace rule_BIA_113_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_113_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the bankrupt's father, mother, child, sister, brother, uncle or aunt by blood, adoption, marriage or common-law partnership, or the bankrupt's spouse or common-law partner; where the bankrupt is a corporation, any officer, director or employee of the bankrupt corporation; and where the bankrupt is a corporation, any wholly owned subsidiary corporation or any officer, director or employee of that subsidiary" = true ∧
    x.premise "For voting on the appointment of inspectors, the court has not given permission" = true ∧
    x.premise "If the court gives permission, any condition it imposes must be met" = true ∧
    x.performed "The bankrupt's father, mother, child, sister, brother, uncle or aunt by blood, adoption, marriage or common-law partnership, or the bankrupt's spouse or common-law partner, and, where the bankrupt is a corporation, any officer, director or employee of the bankrupt corporation and any wholly owned subsidiary corporation or any officer, director or employee of that subsidiary, are not entitled to vote on the appointment of a trustee, and are not entitled to vote on the appointment of inspectors except with the permission of the court and on any condition that the court may impose." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_113_3, and_assoc]

end rule_BIA_113_3

namespace rule_BIA_114_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_114_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "A minute of a meeting signed at that or the next meeting by a person describing itself as or appearing to be its chair is admitted in evidence without further proof." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_114_1, and_assoc]

end rule_BIA_114_1

namespace rule_BIA_114_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_114_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "A minute was signed by the chair" = true ∧
    x.premise "The contrary is not proved" = true ∧
    x.candidate "Until the contrary is proved, a meeting whose minute the chair signed is deemed duly convened and held, and its resolutions and proceedings duly passed or had." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_114_2, and_assoc]

end rule_BIA_114_2

namespace rule_BIA_115

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_115 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "the Act" = false ∧
    x.candidate "Subject to the Act, questions at meetings of creditors are decided by a majority of votes, counting one vote for each dollar of each claim that is not disallowed." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_115, and_assoc]

end rule_BIA_115

namespace rule_BIA_115_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_115_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the court" = true ∧
    x.premise "An application to revoke or vary a decision that affects or could affect the outcome of a vote" = true ∧
    x.invoked "On an application to revoke or vary a decision that affects or could affect a vote's outcome, the court may make any appropriate order, including suspending the vote's effect pending the application or redetermining the outcome." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_115_1, and_assoc]

end rule_BIA_115_1

namespace rule_BIA_116_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_116_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the creditors" = true ∧
    x.premise "At the first or a subsequent meeting of creditors" = true ∧
    x.performed "At the first or a later meeting, the creditors must by resolution appoint up to five inspectors of the estate or agree not to appoint any." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_116_1, and_assoc]

end rule_BIA_116_1

namespace rule_BIA_116_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_116_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person" = true ∧
    x.premise "The person is a party to a contested action or proceeding by or against the estate" = true ∧
    x.performed "A party to a contested action or proceeding by or against the estate may not be appointed or act as inspector." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_116_2, and_assoc]

end rule_BIA_116_2

namespace rule_BIA_116_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_116_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "The inspectors' powers may be exercised by a majority of them." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_116_3, and_assoc]

end rule_BIA_116_3

namespace rule_BIA_116_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_116_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the creditors or inspectors" = true ∧
    x.premise "There is a vacancy on the board of inspectors" = true ∧
    x.invoked "The creditors or the inspectors may at any meeting fill a vacancy on the board of inspectors." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_116_4, and_assoc]

end rule_BIA_116_4

namespace rule_BIA_116_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_116_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the creditors or the court" = true ∧
    x.premise "For the court: on the application of the trustee or a creditor" = true ∧
    x.invoked "The creditors at any meeting, or the court on application of the trustee or a creditor, may revoke an inspector's appointment and appoint another." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_116_5, and_assoc]

end rule_BIA_116_5

namespace rule_BIA_117_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_117_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.premise "Requested in writing by a majority of the inspectors (for the duty)" = true ∧
    x.performed "The trustee may call a meeting of inspectors when it deems it advisable, and must when a majority of the inspectors requests it in writing." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_117_1, and_assoc]

end rule_BIA_117_1

namespace rule_BIA_117_1_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_117_1_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an inspector" = true ∧
    x.premise "All the other inspectors consent" = true ∧
    x.premise "The means let all participants communicate with each other" = true ∧
    x.invoked "With all other inspectors' consent, an inspector may take part in a meeting of inspectors by telephone or other means that let all participants communicate, and is deemed present." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_117_1_1, and_assoc]

end rule_BIA_117_1_1

namespace rule_BIA_117_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_117_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.premise "Equal division of opinion at a meeting of inspectors" = true ∧
    x.premise "Not resolved by seeking an absent inspector's opinion" = true ∧
    x.premise "The difference does not concern the trustee's personal conduct or interest (otherwise the creditors or the court resolve it)" = true ∧
    x.performed "On an equal division at a meeting of inspectors, an absent inspector's opinion must be sought; a difference that remains is resolved by the trustee, unless it concerns the trustee's personal conduct or interest, in which case the creditors or the court resolve it." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_117_2, and_assoc]

end rule_BIA_117_2

namespace rule_BIA_118

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_118 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.premise "The inspectors fail to exercise the powers conferred on them" = true ∧
    x.performed "If the inspectors fail to exercise their powers, the trustee must call a meeting of creditors to substitute other inspectors and to take any necessary action or directions." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_118, and_assoc]

end rule_BIA_118

namespace rule_BIA_119_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_119_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.premise "Directions given by resolution of the creditors at a general meeting or by the inspectors" = true ∧
    x.defeats "the Act" = false ∧
    x.performed "Subject to the Act, the trustee must have regard, in administering and distributing the property, to directions given by resolution of the creditors at a general meeting or by the inspectors; the creditors' directions are deemed to override the inspectors' in a conflict." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_119_1, and_assoc]

end rule_BIA_119_1

namespace rule_BIA_119_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_119_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the court" = true ∧
    x.premise "At the instance of the trustee or any interested person" = true ∧
    x.invoked "On the instance of the trustee or any interested person, the court may review the inspectors' decisions and actions, revoke or vary them, give directions, permission or authority in their place, or refer a matter back to them." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_119_2, and_assoc]

end rule_BIA_119_2

namespace rule_BIA_120_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_120_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an inspector" = true ∧
    x.premise "No prior approval of the court" = true ∧
    x.performed "An inspector may not, directly or indirectly, buy or acquire property of the estate for itself or another, except with the court's prior approval." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_120_1, and_assoc]

end rule_BIA_120_1

namespace rule_BIA_120_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_120_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The act was done in good faith" = true ∧
    x.candidate "No defect or irregularity in an inspector's appointment vitiates an act the inspector did in good faith." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_120_2, and_assoc]

end rule_BIA_120_2

namespace rule_BIA_120_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_120_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the inspectors" = true ∧
    x.defeats "120(4)" = false ∧
    x.performed "The inspectors must from time to time verify the estate's bank balance, examine the trustee's accounts, inquire into the adequacy of the trustee's security and, subject to 120(4), approve the trustee's final statement of receipts and disbursements, dividend sheet and disposition of unrealized property." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_120_3, and_assoc]

end rule_BIA_120_3

namespace rule_BIA_120_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_120_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the inspectors" = true ∧
    x.premise "Before approving the final statement of receipts and disbursements" = true ∧
    x.performed "Before approving the trustee's final statement, the inspectors must be satisfied that all property is accounted for and the administration completed as far as reasonably possible, and decide whether disbursements and expenses are proper and authorized and fees and remuneration just and reasonable." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_120_4, and_assoc]

end rule_BIA_120_4

namespace rule_BIA_120_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_120_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an inspector" = true ∧
    x.invoked "Each inspector may be repaid actual and necessary travel expenses for its duties and paid the prescribed fee per meeting. What is prescribed (General Rules) is not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_120_5, and_assoc]

end rule_BIA_120_5

namespace rule_BIA_120_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_120_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an inspector" = true ∧
    x.premise "Duly authorized by the creditors or the other inspectors" = true ∧
    x.premise "The court approves the fee" = true ∧
    x.invoked "An inspector authorized by the creditors or the other inspectors to perform special services may be allowed a special fee, subject to the court's approval, which may vary it." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_120_6, and_assoc]

end rule_BIA_120_6

namespace rule_BIA_121_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_121_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The debt or liability exists on the day of the bankruptcy, or" = true ∧
    x.premise "It arises before discharge from an obligation incurred before the day of the bankruptcy" = true ∧
    x.candidate "Claims provable: all debts and liabilities, present or future, to which the bankrupt is subject on the day of the bankruptcy, or may become subject before discharge because of an obligation incurred before that day, are deemed claims provable." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_121_1, and_assoc]

end rule_BIA_121_1

namespace rule_BIA_121_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_121_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The claim is contingent or unliquidated" = true ∧
    x.candidate "Whether a contingent or unliquidated claim is provable, and its value, are determined under s. 135 (the trustee, under 135(1.1), with appeal under 135(4))." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_121_2, and_assoc]

end rule_BIA_121_2

namespace rule_BIA_121_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_121_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a creditor" = true ∧
    x.premise "The debt is not payable at the date of the bankruptcy" = true ∧
    x.invoked "A creditor may prove a debt not payable at the date of the bankruptcy and receive dividends equally with other creditors, deducting only a rebate of interest at 5 per cent a year from the declaration of a dividend to the date the debt would have become payable. Not typed: the rebate runs over a span of time." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_121_3, and_assoc]

end rule_BIA_121_3

namespace rule_BIA_121_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_121_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The debt or liability is one in s. 178(1)(b) or (c)" = true ∧
    x.premise "Payable under an order or agreement made before the date of the initial bankruptcy event" = true ∧
    x.premise "Made while the spouse, former spouse, former common-law partner or child was living apart from the bankrupt" = true ∧
    x.candidate "A claim for a debt or liability in s. 178(1)(b) or (c) (support and maintenance) under an order or agreement made before the date of the initial bankruptcy event, while the spouse, former spouse, former common-law partner or child lived apart from the bankrupt, is a claim provable, for periodic or lump sum amounts. Section 178 is encoded by block bia-discharge. The date of the initial bankruptcy event (s. 2) is not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_121_4, and_assoc]

end rule_BIA_121_4

namespace rule_BIA_122_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_122_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The debtor becomes bankrupt after a proposal" = true ∧
    x.candidate "If a debtor becomes bankrupt after a proposal, the proposal creditors' claims are provable for their full amount less any dividends paid under the proposal." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_122_1, and_assoc]

end rule_BIA_122_1

namespace rule_BIA_122_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_122_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a creditor" = true ∧
    x.premise "Interest is provable but no rate was agreed" = true ∧
    x.invoked "If interest on a debt is provable but no rate was agreed, the creditor may prove interest at up to 5 per cent a year to the date of the bankruptcy, from when the debt was payable if evidenced in writing, otherwise from notice to the debtor of the interest claimed. Not typed: the interest runs over a span of time." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_122_2, and_assoc]

end rule_BIA_122_2

namespace rule_BIA_123

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_123 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The bankrupt was liable on distinct contracts as a member of two or more firms, or as sole contractor and member of a firm" = true ∧
    x.candidate "That firms share members, or that a sole contractor is also a joint contractor, does not prevent proof on distinct contracts against the properties liable on them." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_123, and_assoc]

end rule_BIA_123

namespace rule_BIA_124_1

abbrev CaseFacts := Findings (ClaimProofCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.BiaClaimsPriorities.rule_BIA_124_1.claimProofCond.any (evalClaimProofCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_124_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a creditor" = true ∧
    x.performed "Every creditor must prove its claim; a creditor who does not is not entitled to share in any distribution." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_124_1, and_assoc]

end rule_BIA_124_1

namespace rule_BIA_124_2

abbrev CaseFacts := Findings (ClaimProofCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.BiaClaimsPriorities.rule_BIA_124_2.claimProofCond.any (evalClaimProofCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_124_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a creditor" = true ∧
    x.performed "A claim is proved by delivering a proof of claim in the prescribed form to the trustee. What is prescribed (General Rules) is not encoded." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_124_2, and_assoc]

end rule_BIA_124_2

namespace rule_BIA_124_3

abbrev CaseFacts := Findings (ClaimProofCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.BiaClaimsPriorities.rule_BIA_124_3.claimProofCond.any (evalClaimProofCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_124_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a creditor or its authorized person" = true ∧
    x.premise "If made by an authorized person, it states the authority and means of knowledge" = true ∧
    x.invoked "The proof may be made by the creditor or by a person it authorizes, who must then state its authority and means of knowledge." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_124_3, and_assoc]

end rule_BIA_124_3

namespace rule_BIA_124_4

abbrev CaseFacts := Findings (ClaimProofCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.BiaClaimsPriorities.rule_BIA_124_4.claimProofCond.any (evalClaimProofCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_124_4 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a creditor" = true ∧
    x.performed "The proof must contain or refer to a statement of account with the particulars of the claim and any counter-claim known to the creditor, and specify the vouchers or other evidence." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_124_4, and_assoc]

end rule_BIA_124_4

namespace rule_BIA_125

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_125 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the court" = true ∧
    x.premise "The proof contains a wilfully false statement or wilful misrepresentation" = true ∧
    x.invoked "If a creditor or other person files a proof of claim with a wilfully false statement or wilful misrepresentation, the court may, besides any other penalty in the Act, disallow the claim in whole or in part." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_125, and_assoc]

end rule_BIA_125

namespace rule_BIA_126_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_126_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a creditor" = true ∧
    x.premise "The creditor has filed a proof of claim" = true ∧
    x.invoked "A creditor who has filed a proof of claim may see and examine the other creditors' proofs." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_126_1, and_assoc]

end rule_BIA_126_1

namespace rule_BIA_126_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_126_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the bankrupt, a labour ministry, a union or a court-appointed representative" = true ∧
    x.premise "A schedule of names, addresses and amounts is attached" = true ∧
    x.invoked "Wage claims of the bankrupt's workers and other employees may be proved in one proof, with a schedule of names, addresses and amounts, by the bankrupt or someone for it, a federal or provincial labour ministry representative, a union representative or a court-appointed representative; a worker may still file a separate proof." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_126_2, and_assoc]

end rule_BIA_126_2

namespace rule_BIA_127_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_127_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a secured creditor" = true ∧
    x.premise "The secured creditor realizes its security" = true ∧
    x.invoked "A secured creditor who realizes its security may prove the balance due after deducting the net amount realized. Typed: excess(securedClaim, netRealized); a balance due cannot be negative." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_127_1, and_assoc]

end rule_BIA_127_1

namespace rule_BIA_127_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_127_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a secured creditor" = true ∧
    x.premise "The security is surrendered to the trustee for the general benefit of the creditors" = true ∧
    x.invoked "A secured creditor who surrenders its security to the trustee for the general benefit of creditors may prove its whole claim." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_127_2, and_assoc]

end rule_BIA_127_2

namespace rule_BIA_128_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_128_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.premise "The trustee has knowledge of property that may be subject to a security" = true ∧
    x.invoked "If the trustee knows of property that may be subject to a security, it may by notice require any person to file a proof of security giving full particulars, the date given and the assessed value. What is prescribed (General Rules) is not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_128_1, and_assoc]

end rule_BIA_128_1

namespace rule_BIA_128_1_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_128_1_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.premise "No proof of security filed within thirty days after service" = true ∧
    x.premise "Leave of the court" = true ∧
    x.invoked "If no proof of security is filed within thirty days after service of the 128(1) notice, the trustee may, with leave of the court, sell or dispose of the property free of the security." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_128_1_1, and_assoc]

end rule_BIA_128_1_1

namespace rule_BIA_128_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_128_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "A secured creditor receives a dividend only on the balance due after deducting the assessed value of its security. Typed: excess(securedClaim, assessedValue); a balance due cannot be negative (s. 112 says \"the balance, if any\")." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_128_2, and_assoc]

end rule_BIA_128_2

namespace rule_BIA_128_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_128_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.invoked "The trustee may redeem a security by paying the secured creditor the debt or the value it assessed in its proof of security." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_128_3, and_assoc]

end rule_BIA_128_3

namespace rule_BIA_129_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_129_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.premise "The trustee is dissatisfied with the assessed value" = true ∧
    x.invoked "If dissatisfied with a security's assessed value, the trustee may require the property to be offered for sale on terms agreed with the creditor or, failing agreement, directed by the court." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_129_1, and_assoc]

end rule_BIA_129_1

namespace rule_BIA_129_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_129_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the creditor or the trustee" = true ∧
    x.premise "The sale is by public auction" = true ∧
    x.invoked "At a public auction under 129(1), the creditor, or the trustee for the estate, may bid or purchase." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_129_2, and_assoc]

end rule_BIA_129_2

namespace rule_BIA_129_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_129_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the court" = true ∧
    x.invoked "The costs and expenses of a sale under s. 129 are in the court's discretion." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_129_4, and_assoc]

end rule_BIA_129_4

namespace rule_BIA_130

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_130 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a secured creditor" = true ∧
    x.premise "The trustee does not elect in writing within one month after the notice, or further time the court allows (for the vesting)" = true ∧
    x.invoked "Despite 128(3) and s. 129, the creditor may by written notice require the trustee to elect whether to redeem the security or have it realized; if the trustee does not elect in writing within one month (or longer time the court allows), it loses the power, the estate's interest in the property vests in the creditor, and the claim is reduced by the security's valuation." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_130, and_assoc]

end rule_BIA_130

namespace rule_BIA_131

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_131 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The security is realized after valuation, by the creditor or under s. 129" = true ∧
    x.candidate "If a creditor realizes its valued security, or it is realized under s. 129, the net amount realized replaces the earlier valuation and is treated as an amended valuation by the creditor." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_131, and_assoc]

end rule_BIA_131

namespace rule_BIA_132_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_132_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a secured creditor" = true ∧
    x.premise "The trustee has not elected to acquire the security" = true ∧
    x.premise "Good faith mistaken estimate, or a change in value since the previous valuation, shown to the trustee or the court" = true ∧
    x.invoked "If the trustee has not elected to acquire the security, the creditor may amend its valuation and proof on showing the trustee or court that they were made in good faith on a mistaken estimate, or that the security's value has changed." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_132_1, and_assoc]

end rule_BIA_132_1

namespace rule_BIA_132_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_132_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a secured creditor" = true ∧
    x.premise "The trustee has not allowed it without application to the court" = true ∧
    x.performed "An amendment is made at the creditor's cost and on the court's terms, unless the trustee allows it without application to the court." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_132_2, and_assoc]

end rule_BIA_132_2

namespace rule_BIA_132_3_a

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_132_3_a x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a secured creditor" = true ∧
    x.premise "The valuation was amended under s. 132" = true ∧
    x.premise "The creditor received more than the amended valuation entitles it to" = true ∧
    x.performed "After an amended valuation, the creditor must forthwith repay any surplus dividend received beyond its entitlement on the amended valuation." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_132_3_a, and_assoc]

end rule_BIA_132_3_a

namespace rule_BIA_132_3_b

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_132_3_b x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a secured creditor" = true ∧
    x.premise "The valuation was amended under s. 132" = true ∧
    x.premise "The creditor received less because of the original valuation" = true ∧
    x.premise "Dividends declared before the amendment was filed are not disturbed" = true ∧
    x.invoked "After an amended valuation, the creditor is entitled to be paid, from money available for dividend and before any future dividend, what it failed to receive because of the original valuation, but may not disturb a dividend declared before the amendment was filed." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_132_3_b, and_assoc]

end rule_BIA_132_3_b

namespace rule_BIA_133

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_133 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a secured creditor" = true ∧
    x.premise "The secured creditor does not comply with ss. 127 to 132" = true ∧
    x.incident "A secured creditor who does not comply with ss. 127 to 132 is excluded from any dividend." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_133, and_assoc]

end rule_BIA_133

namespace rule_BIA_134

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_134 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a creditor" = true ∧
    x.defeats "130" = false ∧
    x.performed "Subject to s. 130, no creditor receives more than one hundred cents on the dollar plus interest as the Act provides." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_134, and_assoc]

end rule_BIA_134

namespace rule_BIA_135_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_135_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.performed "The trustee must examine every proof of claim or of security and its grounds, and may require further evidence." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_135_1, and_assoc]

end rule_BIA_135_1

namespace rule_BIA_135_1_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_135_1_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.premise "The claim is contingent or unliquidated" = true ∧
    x.defeats "135(4)" = false ∧
    x.defeats "135(5)" = false ∧
    x.performed "The trustee must determine whether a contingent or unliquidated claim is provable and, if so, value it; the claim is then, subject to s. 135, deemed proved to the amount of its valuation." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_135_1_1, and_assoc]

end rule_BIA_135_1_1

namespace rule_BIA_135_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_135_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.invoked "The trustee may disallow, in whole or in part, any claim, any right to a priority under the Act's order of priority, or any security." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_135_2, and_assoc]

end rule_BIA_135_2

namespace rule_BIA_135_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_135_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.premise "A determination under 135(1.1) or a disallowance under 135(2)" = true ∧
    x.performed "After a 135(1.1) determination or a 135(2) disallowance, the trustee must forthwith give the person concerned a notice of the reasons. What is prescribed (General Rules) is not encoded." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_135_3, and_assoc]

end rule_BIA_135_3

namespace rule_BIA_135_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_135_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "No appeal within thirty days after service of the notice, or further time allowed on an application made within that period" = true ∧
    x.candidate "A determination or disallowance is final and conclusive unless the person appeals to the court within thirty days after service of the notice, or further time the court allows on an application made in that period. The appeal follows the General Rules (not encoded)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_135_4, and_assoc]

end rule_BIA_135_4

namespace rule_BIA_135_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_135_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the court" = true ∧
    x.premise "The trustee declines to interfere" = true ∧
    x.premise "On the application of a creditor or the debtor" = true ∧
    x.invoked "On application of a creditor or the debtor, the court may expunge or reduce a proof of claim or of security if the trustee declines to interfere." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_135_5, and_assoc]

end rule_BIA_135_5

namespace rule_BIA_136_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_136_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.premise "The proceeds are realized from the property of the bankrupt" = true ∧
    x.defeats "secured creditors' rights (s. 2)" = false ∧
    x.performed "Subject to the rights of secured creditors, the proceeds realized from the bankrupt's property are applied in the order of 136(1)(a) to (j), each class paid before the next. The provision is in the passive; the trustee applies the proceeds." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_136_1, and_assoc]

end rule_BIA_136_1

namespace rule_BIA_136_1_a

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_136_1_a x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The bankrupt is deceased" = true ∧
    x.candidate "First class: for a deceased bankrupt, the reasonable funeral and testamentary expenses incurred by the legal representative (in Quebec, the successors or heirs)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_136_1_a, and_assoc]

end rule_BIA_136_1_a

namespace rule_BIA_136_1_b

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_136_1_b x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Second class: the costs of administration, in order: (i) expenses and fees of a person acting under a direction under s. 14.03(1)(a), (ii) the trustee's expenses and fees, (iii) legal costs. Section 14.03 is outside the block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_136_1_b, and_assoc]

end rule_BIA_136_1_b

namespace rule_BIA_136_1_c

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_136_1_c x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Third class: the levy payable under s. 147." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_136_1_c, and_assoc]

end rule_BIA_136_1_c

namespace rule_BIA_136_1_d

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_136_1_d x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The amount was not paid" = true ∧
    x.candidate "Fourth class: the unpaid amount of the wages, salaries, commissions, compensation or disbursements referred to in ss. 81.3 and 81.4. Those securities are encoded by block bia-property-exemptions." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_136_1_d, and_assoc]

end rule_BIA_136_1_d

namespace rule_BIA_136_1_d_01

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_136_1_d_01 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The secured creditor received less because of ss. 81.3 and 81.4" = true ∧
    x.candidate "Next: the difference between what a secured creditor would have received but for ss. 81.3 and 81.4 and what it actually received. Typed as wouldHaveReceived minus actuallyReceived (the text names a difference, with no floor words; the wage securities can only reduce what the secured creditor receives)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_136_1_d_01, and_assoc]

end rule_BIA_136_1_d_01

namespace rule_BIA_136_1_d_02

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_136_1_d_02 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The secured creditor received less because of ss. 81.5 and 81.6" = true ∧
    x.candidate "Next: the same difference for ss. 81.5 and 81.6 (the pension contribution securities)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_136_1_d_02, and_assoc]

end rule_BIA_136_1_d_02

namespace rule_BIA_136_1_d_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_136_1_d_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The claim is provable by virtue of 121(4)" = true ∧
    x.premise "Periodic amounts: only those accrued in the year before the date of the bankruptcy" = true ∧
    x.candidate "Next: support claims in s. 178(1)(b) or (c), if provable under 121(4), for periodic amounts accrued in the year before the date of the bankruptcy plus any lump sum payable. Not typed: the periodic part is a one-year accrual." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_136_1_d_1, and_assoc]

end rule_BIA_136_1_d_1

namespace rule_BIA_136_1_e

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_136_1_e x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Assessed or levied within the two years immediately preceding the bankruptcy" = true ∧
    x.premise "Not a secured claim against the real property or immovables" = true ∧
    x.candidate "Next: municipal taxes assessed or levied within the two years before the bankruptcy that are not a secured claim against the bankrupt's real property, but not more than the value of the bankrupt's interest in the taxed property as declared by the trustee. Typed: lesser(municipalTaxes, declaredValue)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_136_1_e, and_assoc]

end rule_BIA_136_1_e

namespace rule_BIA_136_1_f

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_136_1_f x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Arrears: the three months immediately preceding the bankruptcy" = true ∧
    x.premise "Accelerated rent: at most three months following the bankruptcy, and only if the lease entitles the lessor to it" = true ∧
    x.candidate "Next: the lessor, for arrears of rent for the three months before the bankruptcy and accelerated rent for up to three months after, if the lease entitles it, the total not exceeding the realization from the property on the leased premises; accelerated rent paid is credited against the trustee's occupation rent. Typed: lesser(add(arrearsRent, acceleratedRent), realizationOnPremises), where the two rents are already limited to their three-month periods." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_136_1_f, and_assoc]

end rule_BIA_136_1_f

namespace rule_BIA_136_1_g

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_136_1_g x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Next: the fees and costs in s. 70(2), only to the extent of the realization from the property exigible under them. Section 70(2) is encoded by block bia-property-exemptions. Typed: lesser(costs70_2, realizationExigible)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_136_1_g, and_assoc]

end rule_BIA_136_1_g

namespace rule_BIA_136_1_h

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_136_1_h x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The bankrupt became bankrupt before the prescribed date" = true ∧
    x.candidate "Next, only for a bankrupt who became bankrupt before the prescribed date: debts under workers' compensation or unemployment insurance Acts or Income Tax Act withholding obligations, rateably. What is prescribed (General Rules) is not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_136_1_h, and_assoc]

end rule_BIA_136_1_h

namespace rule_BIA_136_1_i

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_136_1_i x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Workers' compensation does not apply to the injuries" = true ∧
    x.candidate "Next: claims for injuries to the bankrupt's employees not covered by workers' compensation, only to the extent of money received from persons guaranteeing the bankrupt against those damages. Typed: lesser(injuryClaims, guarantorMoneys)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_136_1_i, and_assoc]

end rule_BIA_136_1_i

namespace rule_BIA_136_1_j

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_136_1_j x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The bankrupt became bankrupt before the prescribed date" = true ∧
    x.candidate "Last, only for a bankrupt who became bankrupt before the prescribed date: Crown claims not in (a) to (i), rateably, despite any statutory preference to the contrary. What is prescribed (General Rules) is not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_136_1_j, and_assoc]

end rule_BIA_136_1_j

namespace rule_BIA_136_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_136_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.premise "Funds are available for the purpose" = true ∧
    x.premise "Subject to retaining the sums needed for the costs of administration or otherwise" = true ∧
    x.performed "Subject to keeping what is needed for the costs of administration or otherwise, payments under 136(1) are made as soon as funds are available." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_136_2, and_assoc]

end rule_BIA_136_2

namespace rule_BIA_136_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_136_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a creditor" = true ∧
    x.premise "The creditor's rights are restricted by s. 136" = true ∧
    x.defeats "136(1)" = false ∧
    x.invoked "A creditor whose rights are restricted by s. 136 ranks as an unsecured creditor for any balance of its claim." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_136_3, and_assoc]

end rule_BIA_136_3

namespace rule_BIA_137_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_137_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a creditor not at arm's length" = true ∧
    x.premise "The transaction was entered into before the bankruptcy" = true ∧
    x.premise "The creditor was not at arm's length with the debtor at that time" = true ∧
    x.premise "Not a proper transaction in the opinion of the trustee or the court" = true ∧
    x.defeats "141" = false ∧
    x.performed "A creditor who, before the debtor's bankruptcy, entered into a transaction with the debtor while not at arm's length with it may not claim a dividend on a claim arising from that transaction until all other creditors' claims are satisfied, unless the trustee or the court finds it a proper transaction. Arm's length and related persons (s. 4) are not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_137_1, and_assoc]

end rule_BIA_137_1

namespace rule_BIA_139

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_139 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a lender" = true ∧
    x.premise "The borrower is engaged or about to engage in trade or business, and the loan is under a contract with the borrower" = true ∧
    x.premise "The interest varies with profits, or the lender shares in profits" = true ∧
    x.premise "The borrower becomes bankrupt" = true ∧
    x.defeats "141" = false ∧
    x.performed "A lender whose loan to a borrower in trade or business carries interest varying with profits, or a share of profits, recovers nothing on the loan until all the borrower's other creditors are satisfied, if the borrower becomes bankrupt." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_139, and_assoc]

end rule_BIA_139

namespace rule_BIA_140

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_140 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an officer or director" = true ∧
    x.premise "The bankrupt is a corporation" = true ∧
    x.defeats "136(1)(d)" = false ∧
    x.performed "When a corporation is bankrupt, no officer or director has its claim for wages, salary, commission or compensation preferred under s. 136." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_140, and_assoc]

end rule_BIA_140

namespace rule_BIA_140_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_140_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a creditor" = true ∧
    x.premise "The claim is an equity claim" = true ∧
    x.defeats "141" = false ∧
    x.performed "No dividend is paid on an equity claim until all claims that are not equity claims are satisfied. Equity claim (s. 2) is not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_140_1, and_assoc]

end rule_BIA_140_1

namespace rule_BIA_141

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_141 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.defeats "136(1)" = false ∧
    x.defeats "137(1)" = false ∧
    x.defeats "139" = false ∧
    x.defeats "140.1" = false ∧
    x.performed "Subject to the Act, all claims proved in a bankruptcy are paid rateably." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_141, and_assoc]

end rule_BIA_141

namespace rule_BIA_142_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_142_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.premise "The partners are bankrupt" = true ∧
    x.performed "When partners are bankrupt, their joint property goes first to their joint debts and each partner's separate property first to its separate debts." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_142_1, and_assoc]

end rule_BIA_142_1

namespace rule_BIA_142_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_142_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.premise "There is a surplus of the separate properties" = true ∧
    x.performed "A surplus of the partners' separate properties is dealt with as joint property." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_142_2, and_assoc]

end rule_BIA_142_2

namespace rule_BIA_142_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_142_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.premise "There is a surplus of the joint property" = true ∧
    x.performed "A surplus of the joint property is dealt with as part of the separate properties, in proportion to each partner's interest in the joint property. Not typed: the proportion divides by a variable." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_142_3, and_assoc]

end rule_BIA_142_3

namespace rule_BIA_142_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_142_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The bankrupt owes debts individually and as a member of one or more partnerships" = true ∧
    x.candidate "A bankrupt owing debts individually and as partner: each claim ranks first on the estate (individual or partnership) that contracted the debt, and on the others only after their creditors are paid in full." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_142_4, and_assoc]

end rule_BIA_142_4

namespace rule_BIA_142_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_142_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.premise "The joint property is insufficient for costs properly incurred" = true ∧
    x.premise "Consent of the inspectors of the paying estates, or the court's approval" = true ∧
    x.invoked "If a bankrupt partnership's joint property cannot cover costs properly incurred, the trustee may pay the rest from the partners' separate property in proportions it sets, with the consent of the inspectors of those estates or, if refused, the court's approval." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_142_5, and_assoc]

end rule_BIA_142_5

namespace rule_BIA_143

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_143 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.premise "There is a surplus after payment under ss. 136 to 142" = true ∧
    x.performed "A surplus after the claims under ss. 136 to 142 is applied to interest from the date of the bankruptcy at 5 per cent a year on all proved claims, according to their priority. Not typed: the interest runs over a span of time." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_143, and_assoc]

end rule_BIA_143

namespace rule_BIA_144

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_144 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the bankrupt or its legal personal representative or heirs" = true ∧
    x.premise "The creditors are paid in full with interest" = true ∧
    x.premise "The costs, charges and expenses of the proceedings are paid" = true ∧
    x.invoked "The bankrupt, or a deceased bankrupt's legal personal representative or heirs, is entitled to any surplus left after paying the creditors in full with interest and the costs of the proceedings." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_144, and_assoc]

end rule_BIA_144

namespace rule_BIA_145

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_145 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The claim is for injury, death or property damage caused by a motor vehicle, or for injury to property carried in or on one" = true ∧
    x.premise "A provincial statute gives the right" = true ∧
    x.defeats "the Act" = false ∧
    x.candidate "Nothing in the Act affects a provincial statutory right of a person with a claim against the bankrupt for motor vehicle injury, death or property damage to have liability insurance proceeds applied to the claim." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_145, and_assoc]

end rule_BIA_145

namespace rule_BIA_146

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_146 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "136(1)(f)" = false ∧
    x.defeats "73(4)" = false ∧
    x.defeats "84.1(1)" = false ∧
    x.candidate "Subject to the s. 136 ranking, s. 73(4) and s. 84.1, lessors' rights are determined by the law of the province where the leased premises are. Provincial law is outside the encoding." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_146, and_assoc]

end rule_BIA_146

namespace rule_BIA_147_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_147_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The payment is made by the trustee on account of creditors' claims" = true ∧
    x.premise "The payment is not of the s. 70(2) costs" = true ∧
    x.candidate "To pay for the Superintendent's supervision, a levy is payable to the Superintendent, for deposit with the Receiver General, on all payments by the trustee by way of dividend or otherwise on creditors' claims, including the Crown's, except the s. 70(2) costs." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_147_1, and_assoc]

end rule_BIA_147_1

namespace rule_BIA_147_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_147_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.performed "The levy is at a rate fixed by the Governor in Council, charged proportionately against all payments and deducted by the trustee before payment. Typed: rate (an input, fixed outside the Act) times the payment, where the payment is one 147(1) reaches (not the s. 70(2) costs). How the Governor in Council sets the rate (it may be graduated) is not encoded." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_147_2, and_assoc]

end rule_BIA_147_2

namespace rule_BIA_148_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_148_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.premise "As required by the inspectors" = true ∧
    x.premise "Subject to retaining the sums needed for the costs of administration or otherwise" = true ∧
    x.performed "Subject to keeping sums needed for costs of administration or otherwise, the trustee must, as the inspectors require, declare and distribute dividends among the unsecured creditors entitled." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_148_1, and_assoc]

end rule_BIA_148_1

namespace rule_BIA_148_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_148_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.premise "The validity of the claim has not been determined" = true ∧
    x.performed "If a claim's validity is not yet determined, the trustee must keep enough to pay it if it is admitted." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_148_2, and_assoc]

end rule_BIA_148_2

namespace rule_BIA_148_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_148_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a creditor" = true ∧
    x.performed "No action for a dividend lies against the trustee." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_148_3, and_assoc]

end rule_BIA_148_3

namespace rule_BIA_148_3_C

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_148_3_C x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the court" = true ∧
    x.premise "The inspectors directed the payment" = true ∧
    x.premise "The trustee refuses or fails to pay" = true ∧
    x.premise "On the application of any creditor" = true ∧
    x.defeats "148(3)" = false ∧
    x.invoked "If the trustee refuses or fails to pay a dividend after the inspectors direct it, the court may, on a creditor's application, order payment, with interest paid personally by the trustee for the time withheld and the costs of the application." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_148_3_C, and_assoc]

end rule_BIA_148_3_C

namespace rule_BIA_149_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_149_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.premise "After the first meeting of creditors" = true ∧
    x.premise "The trustee knows of the claim and it has not been proved" = true ∧
    x.invoked "After the first meeting, the trustee may notify every person with a known but unproved claim that, unless it proves the claim within 30 days, the trustee will declare a dividend or final dividend without regard to it. What is prescribed (General Rules) is not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_149_1, and_assoc]

end rule_BIA_149_1

namespace rule_BIA_149_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_149_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person notified under 149(1)" = true ∧
    x.premise "Not proved within the time limit or further time the court allows" = true ∧
    x.premise "Not a taxing authority that gave notice within the 149(1) period" = true ∧
    x.performed "Despite anything in the Act, a notified person who does not prove within the time (or court-extended time on merits and a satisfactory explanation) is excluded from any dividend. The taxing authority's extension is BIA-149-2-T." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_149_2, and_assoc]

end rule_BIA_149_2

namespace rule_BIA_149_2_T

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_149_2_T x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxing authority" = true ∧
    x.premise "Notice given to the trustee within the period in 149(1)" = true ∧
    x.premise "The notice says the authority proposes to file a claim as soon as the amount has been ascertained" = true ∧
    x.defeats "149(2)" = false ∧
    x.invoked "A taxing authority may notify the trustee within the 149(1) period that it proposes to file a claim once the amount is ascertained; the time to file is then extended to three months, or more if the court allows." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_149_2_T, and_assoc]

end rule_BIA_149_2_T

namespace rule_BIA_149_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_149_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the federal or provincial Crown, or a provincial pension-plan or taxing authority claiming under 149(3)(a)-(k)" = true ∧
    x.premise "The claim is for an amount payable under an Act or provision in 149(3)(a)-(i) or (k) (paragraph (j) is repealed); for paragraph (b), the CPP or Employment Insurance Act provision refers to the Income Tax Act and provides for collecting a CPP-defined contribution, an EIA-defined employee's or employer's premium, or an EIA Part VII.1 premium (and related interest, penalties or other amounts)" = true ∧
    x.premise "For paragraph (c), the provincial legislation has a similar purpose to or refers to the Income Tax Act, and paragraph (c) applies only to the extent the legislation provides for collecting a sum (and related interest, penalties or other amounts) that either (i) was withheld or deducted by a person from a payment to another person in respect of a tax similar in nature to the income tax imposed on individuals under the Income Tax Act or (ii) is of the same nature as a CPP contribution where the province is a 'province providing a comprehensive pension plan' and the provincial legislation establishes a 'provincial pension plan' (both as defined in CPP s. 3(1))" = true ∧
    x.premise "Filed within a 149(2) time limit, or within three months after the return of income or other evidence of the facts on which the claim is based is filed with or comes to the attention of the Minister of National Revenue (or, for paragraph (c), the minister in that province responsible for the legislation)" = true ∧
    x.candidate "Despite 149(2), a claim for an amount payable under (a) the Income Tax Act, (b) any provision of the Canada Pension Plan (CPP) or Employment Insurance Act (EIA) referring to the Income Tax Act that provides for collecting a CPP-defined contribution, an EIA-defined employee's or employer's premium, or an EIA Part VII.1 premium (and related interest, penalties or other amounts), (c) provincial legislation with a similar purpose to or referring to the Income Tax Act — to the extent it provides for collecting a sum (and related interest, penalties or other amounts) that either (i) was withheld or deducted by a person from a payment to another person in respect of a tax similar in nature to the income tax imposed on individuals under the Income Tax Act or (ii) is of the same nature as a CPP contribution where the province is a 'province providing a comprehensive pension plan' and the provincial legislation establishes a 'provincial pension plan', both as defined in CPP s. 3(1) — (d) the Excise Tax Act, (e) the Excise Act, 2001, (f) the Customs Act, (g) the Air Travellers Security Charge Act, (h) the Underused Housing Tax Act, (i) the Select Luxury Items Tax Act or (k) the Global Minimum Tax Act (paragraph (j) is repealed) may be filed within a 149(2) time limit or within three months after the return of income or other evidence of the facts on which the claim is based is filed with or comes to the attention of the Minister of National Revenue (or, for an amount payable under paragraph (c) legislation, the minister in that province responsible for the legislation). The provision is in the passive; those external Acts, provisions, definitions and provincial legislation are outside the encoding." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_149_3, and_assoc]

end rule_BIA_149_3

namespace rule_BIA_149_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_149_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.premise "The trustee has not retained sufficient funds for possible 149(3) claims" = true ∧
    x.premise "Less than three months since the trustee filed all required returns" = true ∧
    x.performed "Unless it keeps enough for claims that may be filed under 149(3), the trustee may not declare a dividend until three months after filing all the returns it must file." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_149_4, and_assoc]

end rule_BIA_149_4

namespace rule_BIA_150

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_150 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a creditor" = true ∧
    x.premise "The creditor had not proved before the declaration of a dividend" = true ∧
    x.premise "The creditor has now proved its claim" = true ∧
    x.invoked "A creditor who proves after a dividend is declared is paid the missed dividends out of money in the trustee's hands before any future dividend, but may not disturb a dividend already declared, except on the court's terms." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_150, and_assoc]

end rule_BIA_150

namespace rule_BIA_151

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_151 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.premise "All property realized, or all that can be without needlessly protracting the administration" = true ∧
    x.premise "All claims to rank are settled or determined" = true ∧
    x.defeats "the Act" = false ∧
    x.performed "When the trustee has realized all the property (or all that can be realized without needlessly prolonging the administration, in its and the inspectors' joint opinion) and the claims are settled or determined, it must prepare a final statement of receipts and disbursements and a dividend sheet and, subject to the Act, divide the property among the creditors who proved." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_151, and_assoc]

end rule_BIA_151

namespace rule_BIA_152_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_152_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.performed "The final statement must give a complete account of money received, interest received, money disbursed and expenses, money disbursed for services provided by persons related to (or, in French, not dealing at arm's length with) the trustee, and the remuneration claimed, and full particulars and value of unrealized property, why it was not realized and its disposition. Arm's length and related persons (s. 4) are not encoded." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_152_1, and_assoc]

end rule_BIA_152_1

namespace rule_BIA_152_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_152_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.performed "The statement is prepared in the prescribed form, as nearly as circumstances permit, and submitted with the dividend sheet to the inspectors for approval. What is prescribed (General Rules) is not encoded." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_152_2, and_assoc]

end rule_BIA_152_2

namespace rule_BIA_152_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_152_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.premise "The inspectors have approved them" = true ∧
    x.performed "After the inspectors approve them, the trustee must send a copy of the statement and dividend sheet to the Superintendent." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_152_3, and_assoc]

end rule_BIA_152_3

namespace rule_BIA_152_4A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_152_4A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Superintendent" = true ∧
    x.invoked "The Superintendent may comment as he sees fit." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_152_4A, and_assoc]

end rule_BIA_152_4A

namespace rule_BIA_152_4B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_152_4B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.premise "The Superintendent has commented under 152(4)" = true ∧
    x.premise "The trustee's accounts are on taxation before the taxing officer" = true ∧
    x.performed "The trustee must place the Superintendent's comments before the taxing officer for the taxing officer's consideration on the taxation of the trustee's accounts." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_152_4B, and_assoc]

end rule_BIA_152_4B

namespace rule_BIA_152_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_152_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.premise "The Superintendent has commented or advised it has no comments" = true ∧
    x.premise "The trustee's accounts have been taxed" = true ∧
    x.performed "Once the Superintendent has commented or said it has none, and the accounts are taxed, the trustee must send every proved creditor, the registrar, the Superintendent and the bankrupt the final statement, the dividend sheet and notice that it will pay a final dividend 15 days after sending and apply for discharge at least 30 days after payment. What is prescribed (General Rules) is not encoded." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_152_5, and_assoc]

end rule_BIA_152_5

namespace rule_BIA_152_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_152_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an interested person" = true ∧
    x.premise "No notice of objection filed with the registrar and served on the trustee before the 15 days expire" = true ∧
    x.performed "No one may object to the final statement and dividend sheet unless, before the 15 days expire, it files a notice of objection with reasons with the registrar and serves a copy on the trustee." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_152_6, and_assoc]

end rule_BIA_152_6

namespace rule_BIA_153

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_153 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.premise "Joint and separate properties are being administered" = true ∧
    x.invoked "When joint and separate properties are administered, dividends may be declared together and the trustee apportions the expenses." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_153, and_assoc]

end rule_BIA_153

namespace rule_BIA_154_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_154_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.premise "Before proceeding to discharge" = true ∧
    x.performed "Before discharge, the trustee must send unclaimed dividends and undistributed funds (other than those the General Rules exempt) to the Superintendent for deposit with the Receiver General, with a list of the creditors entitled, their addresses as known and the amounts. What is prescribed (General Rules) is not encoded." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_154_1, and_assoc]

end rule_BIA_154_1

namespace rule_BIA_154_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_154_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Receiver General" = true ∧
    x.premise "On application by the creditor" = true ∧
    x.performed "The Receiver General must, on application, pay any creditor its dividend as shown on the list, and the payment has effect as if the trustee made it." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_154_2, and_assoc]

end rule_BIA_154_2

namespace rule_BIA_155

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_155 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The estate is under summary administration" = true ∧
    x.candidate "Section 155 applies its paragraphs to the summary administration of estates." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_155, and_assoc]

end rule_BIA_155

namespace rule_BIA_155_a

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_155_a x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.premise "Summary administration" = true ∧
    x.performed "In a summary administration: proceedings are titled \"Summary Administration\"." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_155_a, and_assoc]

end rule_BIA_155_a

namespace rule_BIA_155_b

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_155_b x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.premise "Summary administration" = true ∧
    x.premise "The official receiver has not directed the security" = true ∧
    x.defeats "16(1)" = false ∧
    x.candidate "In a summary administration: the trustee's s. 16 security is not required unless the official receiver directs it. Section 16 is outside the block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_155_b, and_assoc]

end rule_BIA_155_b

namespace rule_BIA_155_c

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_155_c x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.premise "Summary administration" = true ∧
    x.premise "The trustee does not deem publication expedient and the court has not ordered it" = true ∧
    x.defeats "102(4)" = false ∧
    x.performed "In a summary administration: a notice of the bankruptcy must not be published in a local newspaper unless the trustee deems it expedient or the court orders it." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_155_c, and_assoc]

end rule_BIA_155_c

namespace rule_BIA_155_d

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_155_d x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.premise "Summary administration" = true ∧
    x.performed "In a summary administration: all notices, statements and documents are sent in the prescribed manner. What is prescribed (General Rules) is not encoded." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_155_d, and_assoc]

end rule_BIA_155_d

namespace rule_BIA_155_d_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_155_d_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.premise "Summary administration" = true ∧
    x.premise "Requested by the official receiver, or by creditors holding in the aggregate at least 25% in value of the proven claims" = true ∧
    x.defeats "102(1)" = false ∧
    x.performed "In a summary administration: if the official receiver, or creditors with at least 25% in value of the proven claims, request a first meeting, the trustee must call it, to be held within 21 days after being called. What is prescribed (General Rules) is not encoded." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_155_d_1, and_assoc]

end rule_BIA_155_d_1

namespace rule_BIA_155_e

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_155_e x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.premise "Summary administration" = true ∧
    x.premise "No inspectors appointed" = true ∧
    x.premise "No directions from the creditors" = true ∧
    x.defeats "116(1)" = false ∧
    x.invoked "In a summary administration: there are no inspectors unless the creditors appoint them; without inspectors and absent creditors' directions, the trustee may do anything it could ordinarily do with the inspectors' permission." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_155_e, and_assoc]

end rule_BIA_155_e

namespace rule_BIA_155_f

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_155_f x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.premise "Summary administration" = true ∧
    x.premise "Circumstances specified in the Superintendent's directives" = true ∧
    x.invoked "In a summary administration: in circumstances the Superintendent's directives specify, estates of related individuals that could reasonably be dealt with as one may be." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_155_f, and_assoc]

end rule_BIA_155_f

namespace rule_BIA_155_g

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_155_g x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.premise "Summary administration" = true ∧
    x.premise "Circumstances specified in directives" = true ∧
    x.premise "Superintendent's approval" = true ∧
    x.invoked "In a summary administration: in circumstances the directives specify, and with the Superintendent's approval, the trustee may keep all summary administration money in a single trust account." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_155_g, and_assoc]

end rule_BIA_155_g

namespace rule_BIA_155_h

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_155_h x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.premise "Summary administration" = true ∧
    x.invoked "In a summary administration: notice of bankruptcy and notice of impending automatic discharge, or of an application for discharge, may be given in a single notice. What is prescribed (General Rules) is not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_155_h, and_assoc]

end rule_BIA_155_h

namespace rule_BIA_155_i

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_155_i x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Summary administration" = true ∧
    x.candidate "In a summary administration: despite s. 152, the procedure for the trustee's accounts and their taxation is as prescribed. What is prescribed (General Rules) is not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_155_i, and_assoc]

end rule_BIA_155_i

namespace rule_BIA_155_j

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_155_j x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Summary administration" = true ∧
    x.candidate "In a summary administration: despite s. 41(1), (5) and (6), the procedure for the trustee's discharge is as prescribed. Section 41 is outside the block. What is prescribed (General Rules) is not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_155_j, and_assoc]

end rule_BIA_155_j

namespace rule_BIA_155_k

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_155_k x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.premise "Summary administration" = true ∧
    x.premise "The sale or disposal is to a person related to the bankrupt" = true ∧
    x.premise "The creditors have not decided the authorization is required" = true ∧
    x.defeats "30(4)" = false ∧
    x.candidate "In a summary administration: the court's s. 30(4) authorization for a sale to a person related to the bankrupt is needed only if the creditors decide it is. Section 30 is outside the block. Arm's length and related persons (s. 4) are not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_155_k, and_assoc]

end rule_BIA_155_k

namespace rule_BIA_156

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_156 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.invoked "The trustee receives the prescribed fees and disbursements. What is prescribed (General Rules) is not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_156, and_assoc]

end rule_BIA_156

namespace rule_BIA_156_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_156_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual bankrupt" = true ∧
    x.premise "Never before bankrupt under the laws of Canada or a prescribed jurisdiction" = true ∧
    x.premise "Not required to make payments under s. 68" = true ∧
    x.premise "Total amount required under the agreement is not more than the prescribed amount" = true ∧
    x.premise "Agreement provides that the total amount is to be paid before the expiry of 12 months after discharge" = true ∧
    x.invoked "A first-time individual bankrupt not required to make s. 68 payments may agree with the trustee to pay its fees and disbursements, if the total amount required to be paid under the agreement is not more than the prescribed amount and the agreement provides that that total amount is to be paid before the expiry of the 12-month period after the bankrupt's discharge; the agreement is enforceable after discharge. What is prescribed (General Rules) is not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_156_1, and_assoc]

end rule_BIA_156_1

namespace rule_BIA_157

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaClaimsPriorities.rule_BIA_157 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Summary administration" = true ∧
    x.defeats "155" = false ∧
    x.candidate "Except as s. 155 provides, all the Act's provisions apply to summary administration as far as applicable, with the necessary modifications." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaClaimsPriorities.rule_BIA_157, and_assoc]

end rule_BIA_157

end CaLaw.Semantics.NextOtherBiaClaimsPriorities
