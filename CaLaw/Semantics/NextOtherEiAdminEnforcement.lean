import CaLaw.Rules.EiAdminEnforcement
import CaLaw.Semantics.NextOther

namespace CaLaw.Semantics.NextOtherEiAdminEnforcement
open CaLaw.Semantics.NextOther CaLaw.Rules
set_option maxRecDepth 8192
set_option maxHeartbeats 1000000

namespace r_EI_126_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiAdminEnforcement.r_EI_126_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Commission" = true ∧
    x.invoked "An unpaid amount payable under Part I, II, or VII.1 may be certified by the Commission (a) without delay if the Commission believes the liable person is attempting to avoid payment, or (b) on the expiration of 30 days after default in any other case." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiAdminEnforcement.r_EI_126_1, and_assoc]

end r_EI_126_1

namespace r_EI_126_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiAdminEnforcement.r_EI_126_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Federal Court" = true ∧
    x.performed "On production to the Federal Court, a s. 126(1) certificate shall be registered in the Court and has the same force and effect as a Court judgment for a debt of the certified amount plus statutory interest to the day of payment." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiAdminEnforcement.r_EI_126_2, and_assoc]

end r_EI_126_2

namespace r_EI_126_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiAdminEnforcement.r_EI_126_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Commission" = true ∧
    x.invoked "All reasonable costs and charges attendant on registering a s. 126 certificate are recoverable as if they had been certified and registered under s. 126." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiAdminEnforcement.r_EI_126_3, and_assoc]

end r_EI_126_3

namespace r_EI_126_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiAdminEnforcement.r_EI_126_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Commission" = true ∧
    x.premise "The Commission has knowledge or suspects that a person is or is about to become indebted or liable to make a payment to a person liable under Part I, II, VII.1 or subsection 126(7)" = true ∧
    x.invoked "If the Commission knows or suspects a person is or is about to become indebted or liable to pay a person liable under Part I, II, VII.1, or s. 126(7), it may by notice (served personally or by confirmed delivery service) require payment in whole or in part to the Receiver General." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiAdminEnforcement.r_EI_126_4, and_assoc]

end r_EI_126_4

namespace r_EI_126_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiAdminEnforcement.r_EI_126_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an employer" = true ∧
    x.premise "The Commission has under subsection 126(4) required an employer to pay remuneration otherwise payable to an insured person or individual to the Receiver General" = true ∧
    x.performed "Where the Commission under s. 126(4) requires an employer to garnish an insured person's or individual's remuneration, (a) the requirement applies to all future remuneration payments until the liability is satisfied, and (b) the employer shall pay the stipulated amount out of each remuneration payment to the Receiver General." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiAdminEnforcement.r_EI_126_5, and_assoc]

end r_EI_126_5

namespace r_EI_126_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiAdminEnforcement.r_EI_126_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "The Commission's receipt for money paid as required under s. 126(4) or (5) is a good and sufficient discharge of the original liability to the extent of the payment." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiAdminEnforcement.r_EI_126_6, and_assoc]

end r_EI_126_6

namespace r_EI_126_7

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiAdminEnforcement.r_EI_126_7 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "An amount not paid as required by a garnishment notice under s. 126(4) or (5) is a debt due to Her Majesty." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiAdminEnforcement.r_EI_126_7, and_assoc]

end r_EI_126_7

namespace r_EI_126_8

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiAdminEnforcement.r_EI_126_8 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Commission" = true ∧
    x.invoked "A s. 126(4) notice may be addressed to a person's business name or style, and personal service is valid if left with an adult employee at the addressee's place of business." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiAdminEnforcement.r_EI_126_8, and_assoc]

end r_EI_126_8

namespace r_EI_126_9

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiAdminEnforcement.r_EI_126_9 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Commission" = true ∧
    x.invoked "A s. 126(4) notice may be addressed to a partnership name, and personal service is valid if served on one partner or left with an adult employee at the partnership's place of business." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiAdminEnforcement.r_EI_126_9, and_assoc]

end r_EI_126_9

namespace r_EI_126_10

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiAdminEnforcement.r_EI_126_10 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an authorized person" = true ∧
    x.defeats "126(11)" = false ∧
    x.invoked "At any reasonable time for administering or enforcing the Act (other than Part IV), an authorized person may inspect or examine relevant documents, and (a) subject to s. 126(11), enter premises where the authorized person believes on reasonable grounds that persons are/were employed or records are/should be kept, and (b) require the owner, occupant, or person in charge to provide reasonable assistance, answer proper questions, and attend at the premises." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiAdminEnforcement.r_EI_126_10, and_assoc]

end r_EI_126_10

namespace r_EI_126_11

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiAdminEnforcement.r_EI_126_11 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an authorized person" = true ∧
    x.premise "The premises or place is a dwelling-house" = true ∧
    x.performed "If the premises or place is a dwelling-house, an authorized person may enter only with the occupant's consent or under a warrant issued under s. 126(12)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiAdminEnforcement.r_EI_126_11, and_assoc]

end r_EI_126_11

namespace r_EI_126_12

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiAdminEnforcement.r_EI_126_12 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a judge" = true ∧
    x.premise "Reasonable grounds exist to believe the dwelling-house is a s. 126(10) premises or place" = true ∧
    x.premise "Entry into the dwelling-house is necessary for administering or enforcing the Act (other than Part IV)" = true ∧
    x.premise "Entry has been refused or reasonable grounds exist to believe entry will be refused" = true ∧
    x.invoked "On ex parte application by the Commission, a judge may issue a warrant (subject to conditions) authorizing an authorized person to enter a dwelling-house if satisfied on oath that (a) it is a s. 126(10) premises, (b) entry is necessary for administering/enforcing the Act (other than Part IV), and (c) entry has been or will reasonably be refused." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiAdminEnforcement.r_EI_126_12, and_assoc]

end r_EI_126_12

namespace r_EI_126_13

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiAdminEnforcement.r_EI_126_13 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a judge" = true ∧
    x.premise "The judge is not satisfied that entry into the dwelling-house is necessary" = true ∧
    x.invoked "If not satisfied that dwelling-house entry is necessary, the judge may (a) order the occupant to provide reasonable access to kept documents and (b) make any other appropriate order to carry out the Act (other than Part IV) where access has been or may be expected to be refused." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiAdminEnforcement.r_EI_126_13, and_assoc]

end r_EI_126_13

namespace r_EI_126_14

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiAdminEnforcement.r_EI_126_14 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Commission" = true ∧
    x.defeats "126(15)" = false ∧
    x.invoked "Notwithstanding any other provision of the Act, but subject to s. 126(15), the Commission may for administering/enforcing the Act (other than Part IV), by notice served personally or by confirmed delivery service, require any person to provide within a stated reasonable time (a) information or returns, or (b) any document." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiAdminEnforcement.r_EI_126_14, and_assoc]

end r_EI_126_14

namespace r_EI_126_15

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiAdminEnforcement.r_EI_126_15 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Commission" = true ∧
    x.performed "The Commission shall not impose on a third party a s. 126(14) requirement relating to one or more unnamed persons without first obtaining judicial authorization under s. 126(16)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiAdminEnforcement.r_EI_126_15, and_assoc]

end r_EI_126_15

namespace r_EI_126_16

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiAdminEnforcement.r_EI_126_16 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a judge" = true ∧
    x.premise "The unnamed person or group is ascertainable" = true ∧
    x.premise "The requirement is made to verify compliance with a duty or obligation under the Act (other than Part IV)" = true ∧
    x.invoked "On ex parte application by the Commission, a judge may (subject to conditions) authorize a s. 126(14) requirement on a third party relating to an unnamed person or group if satisfied on oath that (a) the person or group is ascertainable and (b) the requirement is made to verify compliance with the Act (other than Part IV). Paragraphs (c) and (d) are repealed." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiAdminEnforcement.r_EI_126_16, and_assoc]

end r_EI_126_16

namespace r_EI_126_17

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiAdminEnforcement.r_EI_126_17 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Commission" = true ∧
    x.premise "Judicial authorization under subsection 126(16) is granted" = true ∧
    x.performed "If judicial authorization under s. 126(16) is granted, it shall be served together with the s. 126(14) notice." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiAdminEnforcement.r_EI_126_17, and_assoc]

end r_EI_126_17

namespace r_EI_126_18

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiAdminEnforcement.r_EI_126_18 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a third party" = true ∧
    x.invoked "A third party served with a s. 126(16) authorization may, within 15 days after service, apply for review to the granting judge (or another judge of the same court if unable to act)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiAdminEnforcement.r_EI_126_18, and_assoc]

end r_EI_126_18

namespace r_EI_126_19

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiAdminEnforcement.r_EI_126_19 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a judge" = true ∧
    x.invoked "On hearing a s. 126(18) review application, the judge may cancel the authorization if not then satisfied that ss. 126(16)(a) and (b) are met, or confirm or vary it if satisfied they are met." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiAdminEnforcement.r_EI_126_19, and_assoc]

end r_EI_126_19

namespace r_EI_126_20

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiAdminEnforcement.r_EI_126_20 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the inspector, recipient, Commission, or any person acting for the Commission" = true ∧
    x.invoked "For a document inspected, examined, or provided under s. 126(10) or (14), (a) the inspector or recipient (or person acting for the Commission) may make copies, and (b) a copy certified by the Commission or an authorized person is evidence of the original's nature and content with the same probative force as the proven original." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiAdminEnforcement.r_EI_126_20, and_assoc]

end r_EI_126_20

namespace r_EI_126_21

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiAdminEnforcement.r_EI_126_21 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "every person" = true ∧
    x.performed "No person shall hinder, molest, or interfere with any person doing anything authorized under s. 126 (or prevent/attempt to prevent it), and notwithstanding any other Act or law, every person shall, unless unable to do so, do everything required under s. 126." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiAdminEnforcement.r_EI_126_21, and_assoc]

end r_EI_126_21

namespace r_EI_126_22_AUTH

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiAdminEnforcement.r_EI_126_22_AUTH x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Defines 'authorized person' in s. 126 as a person authorized in writing by the Commission for the purposes of s. 126." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiAdminEnforcement.r_EI_126_22_AUTH, and_assoc]

end r_EI_126_22_AUTH

namespace r_EI_126_22_JUDGE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiAdminEnforcement.r_EI_126_22_JUDGE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Defines 'judge' in s. 126 as a judge of a superior court having jurisdiction in the province where the matter arises or a judge of the Federal Court." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiAdminEnforcement.r_EI_126_22_JUDGE, and_assoc]

end r_EI_126_22_JUDGE

namespace r_EI_129

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiAdminEnforcement.r_EI_129 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "When an employer, claimant, or other person gives the Commission written, oral, or documentary evidence required for properly determining a claimant's benefit entitlement, giving that evidence is an occasion of qualified privilege." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiAdminEnforcement.r_EI_129, and_assoc]

end r_EI_129

namespace r_EI_130

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiAdminEnforcement.r_EI_130 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Commission" = true ∧
    x.premise "Another person loses the right to claim benefits in whole or in part due to someone's failure or neglect to comply with the Act or regulations" = true ∧
    x.invoked "If, because of any person's failure or neglect to comply with the Act or regulations, another person loses the right to claim benefits in whole or in part, the Commission may nevertheless pay the benefits." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiAdminEnforcement.r_EI_130, and_assoc]

end r_EI_130

namespace r_EI_131_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiAdminEnforcement.r_EI_131_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the justice, judge or court" = true ∧
    x.premise "A question specified in section 90 arises in legal proceedings" = true ∧
    x.performed "If a s. 90 insurability/earnings question arises in legal proceedings, the justice, judge, or court shall (a) refer it to an authorized CRA officer and defer further proceedings until the ruling is received (if not already decided), and (b) on receipt of the ruling, proceed with hearing and judgment." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiAdminEnforcement.r_EI_131_1, and_assoc]

end r_EI_131_1

namespace r_EI_131_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiAdminEnforcement.r_EI_131_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the justice, judge or court" = true ∧
    x.premise "An appeal has been made under section 91 or section 103" = true ∧
    x.performed "If an appeal has been made under s. 91 or s. 103, the justice, judge, or court shall defer judgment until (a) the Minister of National Revenue's decision (s. 91) or (b) the Tax Court of Canada's decision (s. 103) is received." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiAdminEnforcement.r_EI_131_2, and_assoc]

end r_EI_131_2

namespace r_EI_132_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiAdminEnforcement.r_EI_132_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the justice, judge or court" = true ∧
    x.premise "A question that could be decided by the Commission arises in legal proceedings" = true ∧
    x.performed "If a question that could be decided by the Commission arises in legal proceedings, the justice, judge, or court shall refer it to the Commission and defer further proceedings until the Commission's decision is received." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiAdminEnforcement.r_EI_132_1, and_assoc]

end r_EI_132_1

namespace r_EI_132_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiAdminEnforcement.r_EI_132_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the justice, judge or court" = true ∧
    x.premise "An appeal from a decision of the Commission or an authorized person is pending on the question" = true ∧
    x.performed "If an appeal from a decision of the Commission (or authorized person) is pending on a question arising in legal proceedings, the justice, judge, or court shall defer further proceedings until the appeal decision is received." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiAdminEnforcement.r_EI_132_2, and_assoc]

end r_EI_132_2

namespace r_EI_132_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiAdminEnforcement.r_EI_132_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the justice, judge or court" = true ∧
    x.defeats "Federal Courts Act" = false ∧
    x.performed "On receipt of the decision under s. 132(1) or (2), the justice, judge, or court shall proceed with hearing and judgment, and in proceedings under the Act the decision is conclusive except in accordance with the Federal Courts Act." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiAdminEnforcement.r_EI_132_3, and_assoc]

end r_EI_132_3

namespace r_EI_134_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiAdminEnforcement.r_EI_134_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In proceedings under the Act, certified Commission resolutions/records, documents/entries in Commission custody, statements of contributions/benefits owing, and certified copies/extracts of employer wage/accounting records produced to an inspector are evidence of the facts appearing in them without proof of signature or official character." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiAdminEnforcement.r_EI_134_1, and_assoc]

end r_EI_134_1

namespace r_EI_134_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiAdminEnforcement.r_EI_134_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "A certificate of the Commission or an authorized person stating that a notice, request, demand, or other document was sent by mail is evidence that it was received by the addressee in the ordinary course of the mails." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiAdminEnforcement.r_EI_134_2, and_assoc]

end r_EI_134_2

namespace r_EI_134_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiAdminEnforcement.r_EI_134_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In proceedings under the Act or regulations, a certified print made from a photographic film or electronic permanent record kept by the Commission is admissible in evidence for all purposes for which the recorded document would be admitted, without proof of signature or official character." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiAdminEnforcement.r_EI_134_3, and_assoc]

end r_EI_134_3

namespace r_EI_134_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiAdminEnforcement.r_EI_134_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For greater certainty, a reference to a document in s. 134 includes a document in electronic form." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiAdminEnforcement.r_EI_134_4, and_assoc]

end r_EI_134_4

namespace r_EI_135_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiAdminEnforcement.r_EI_135_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "every person" = true ∧
    x.incident "Every person is guilty of a summary conviction offence who: (a) knowingly makes a false or misleading representation in a benefit claim; (b) knowingly provides false/misleading required information; (b.1) knowingly fails to declare earnings for a claimed period; (c) makes a claim or declaration known to be false or misleading by non-disclosure of facts; (d) knowingly negotiates a special warrant for unentitled benefits; (e) knowingly fails to return a special warrant or excess under s. 44; (f) imports/exports a Commission document to defraud; or (g) participates in, assents to, or acquiesces in any of (a)-(f)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiAdminEnforcement.r_EI_135_1, and_assoc]

end r_EI_135_1

namespace r_EI_135_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiAdminEnforcement.r_EI_135_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "A penalty for that offence has been imposed under section 38, 39 or 65.1" = true ∧
    x.defeats "135(1)" = false ∧
    x.candidate "No prosecution for an offence under s. 135 shall be instituted if an administrative penalty for that offence has been imposed under s. 38, s. 39, or s. 65.1." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiAdminEnforcement.r_EI_135_2, and_assoc]

end r_EI_135_2

namespace r_EI_135_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiAdminEnforcement.r_EI_135_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "every person who commits an offence under section 135" = true ∧
    x.incident "A person who commits a s. 135 offence is liable to (a) a fine of $200 to $5,000 plus up to double the affected/improperly paid benefits (under (i) for para. (1)(b.1) or (ii) in any other appropriate case), or (b) both that fine and imprisonment for up to 6 months." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiAdminEnforcement.r_EI_135_3, and_assoc]

end r_EI_135_3

namespace r_EI_136_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiAdminEnforcement.r_EI_136_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "every person" = true ∧
    x.incident "Every person who contravenes the Act or the regulations is guilty of an offence." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiAdminEnforcement.r_EI_136_1, and_assoc]

end r_EI_136_1

namespace r_EI_136_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiAdminEnforcement.r_EI_136_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "every person" = true ∧
    x.incident "Every person who delays or obstructs a person authorized by the Commission in exercising powers or performing duties under the Act or regulations is guilty of an offence." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiAdminEnforcement.r_EI_136_2, and_assoc]

end r_EI_136_2

namespace r_EI_137

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiAdminEnforcement.r_EI_137 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "every person guilty of an offence under the Act without a specific penalty" = true ∧
    x.incident "Every person guilty of an offence under the Act for which no specific penalty is provided is liable on summary conviction to a fine of $100 to $2,000, imprisonment for up to 6 months, or both." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiAdminEnforcement.r_EI_137, and_assoc]

end r_EI_137

namespace r_EI_138

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiAdminEnforcement.r_EI_138 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "every person in insurable employment and every Part VII.1 self-employed person" = true ∧
    x.performed "Every person employed in insurable employment and every self-employed person to whom Part VII.1 applies must have a Social Insurance Number assigned under an Act of Parliament." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiAdminEnforcement.r_EI_138, and_assoc]

end r_EI_138

namespace r_EI_139

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiAdminEnforcement.r_EI_139 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person whose name changes" = true ∧
    x.premise "The name of a person assigned a Social Insurance Number changes" = true ∧
    x.premise "The person has not already informed another authority empowered to receive that information" = true ∧
    x.performed "When the name of a person assigned a Social Insurance Number changes (by marriage or otherwise), the person shall inform the Commission within 60 days after the change takes effect, unless they have already informed another empowered authority." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiAdminEnforcement.r_EI_139, and_assoc]

end r_EI_139

namespace r_EI_140

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiAdminEnforcement.r_EI_140 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Commission" = true ∧
    x.premise "The Governor in Council approves the regulations" = true ∧
    x.invoked "For ss. 138 and 139, the Commission may, with Governor in Council approval, make regulations respecting (a) SIN applications, (b) assignment and use of SINs, (c) requirements for SIN holders, and (d) requirements for employers." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiAdminEnforcement.r_EI_140, and_assoc]

end r_EI_140

namespace r_EI_142

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EiAdminEnforcement.r_EI_142 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Commission or any other submitting body" = true ∧
    x.performed "All reports, recommendations, and submissions required to be made to the Governor in Council under the Act, whether by the Commission or otherwise, shall be submitted through the Minister." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EiAdminEnforcement.r_EI_142, and_assoc]

end r_EI_142

end CaLaw.Semantics.NextOtherEiAdminEnforcement
