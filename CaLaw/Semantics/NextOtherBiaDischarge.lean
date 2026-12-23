import CaLaw.Rules.BiaDischarge
import CaLaw.Semantics.NextOther

namespace CaLaw.Semantics.NextOtherBiaDischarge
open CaLaw.Semantics.NextOther CaLaw.Rules
set_option maxRecDepth 8192
set_option maxHeartbeats 1000000

namespace rule_BIA_2_DOB

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaDischarge.rule_BIA_2_DOB x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Three alternative events: a bankruptcy order granted against the person, an assignment filed in respect of the person, or the event that causes an assignment to be deemed" = true ∧
    x.candidate "The date of the bankruptcy, in respect of a person, is the date of the granting of a bankruptcy order against the person, the filing of an assignment in respect of the person, or the event that causes an assignment by the person to be deemed." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaDischarge.rule_BIA_2_DOB, and_assoc]

end rule_BIA_2_DOB

namespace rule_BIA_168_1_1

abbrev CaseFacts := Findings (InsolvencyMatter)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.BiaDischarge.rule_BIA_168_1_1.insolvencyCond.any (evalInsolvencyCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaDischarge.rule_BIA_168_1_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The bankrupt is an individual" = true ∧
    x.premise "The bankrupt is not a bankrupt referred to in subsection 172.1(1)" = true ∧
    x.defeats "168.1(2)" = false ∧
    x.defeats "157.1(3)" = false ∧
    x.defeats "172.1(1)" = false ∧
    x.candidate "The automatic discharge rules in paragraphs 168.1(1)(a) and (b) apply to an individual bankrupt, other than a personal income tax debtor under subsection 172.1(1), subject to subsection 168.1(2) and subsection 157.1(3) (not encoded)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaDischarge.rule_BIA_168_1_1, and_assoc]

end rule_BIA_168_1_1

namespace rule_BIA_168_1_1_a_i

abbrev CaseFacts := Findings (InsolvencyMatter)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.BiaDischarge.rule_BIA_168_1_1_a_i.insolvencyCond.any (evalInsolvencyCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaDischarge.rule_BIA_168_1_1_a_i x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Never before bankrupt under the laws of Canada or of any prescribed jurisdiction" = true ∧
    x.premise "Discharge takes effect on the expiry of 9 months after the date of bankruptcy" = true ∧
    x.premise "No opposition to the discharge filed in the 9-month period" = true ∧
    x.premise "Not required, in the 9-month period, to make payments under section 68 to the estate" = true ∧
    x.candidate "A first-time bankrupt is automatically discharged on the expiry of 9 months after the date of bankruptcy, unless in that period an opposition to the discharge has been filed or the bankrupt has been required to make payments under section 68. Automatic discharge is an effect by operation of law; no rule kind names it, so it is carried as a definition of when the discharge takes effect. Payments under section 68 are the surplus income regime (block bia-surplus-income); the reference is a condition, not an override." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaDischarge.rule_BIA_168_1_1_a_i, and_assoc]

end rule_BIA_168_1_1_a_i

namespace rule_BIA_168_1_1_a_ii

abbrev CaseFacts := Findings (InsolvencyMatter)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.BiaDischarge.rule_BIA_168_1_1_a_ii.insolvencyCond.any (evalInsolvencyCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaDischarge.rule_BIA_168_1_1_a_ii x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Never before bankrupt under the laws of Canada or of any prescribed jurisdiction" = true ∧
    x.premise "Discharge takes effect on the expiry of 21 months after the date of bankruptcy" = true ∧
    x.premise "No opposition filed before the automatic discharge takes effect" = true ∧
    x.candidate "A first-time bankrupt is otherwise automatically discharged on the expiry of 21 months after the date of bankruptcy, unless an opposition has been filed before the automatic discharge takes effect. Automatic discharge is an effect by operation of law; no rule kind names it, so it is carried as a definition of when the discharge takes effect." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaDischarge.rule_BIA_168_1_1_a_ii, and_assoc]

end rule_BIA_168_1_1_a_ii

namespace rule_BIA_168_1_1_b_i

abbrev CaseFacts := Findings (InsolvencyMatter)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.BiaDischarge.rule_BIA_168_1_1_b_i.insolvencyCond.any (evalInsolvencyCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaDischarge.rule_BIA_168_1_1_b_i x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Bankrupt one time before under the laws of Canada or of any prescribed jurisdiction" = true ∧
    x.premise "Discharge takes effect on the expiry of 24 months after the date of bankruptcy" = true ∧
    x.premise "No opposition to the discharge filed in the 24-month period" = true ∧
    x.premise "Not required, in the 24-month period, to make payments under section 68 to the estate" = true ∧
    x.candidate "A second-time bankrupt is automatically discharged on the expiry of 24 months after the date of bankruptcy, unless in that period an opposition has been filed or the bankrupt has been required to make payments under section 68. Automatic discharge is an effect by operation of law; no rule kind names it, so it is carried as a definition of when the discharge takes effect. Payments under section 68 are the surplus income regime (block bia-surplus-income); the reference is a condition, not an override." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaDischarge.rule_BIA_168_1_1_b_i, and_assoc]

end rule_BIA_168_1_1_b_i

namespace rule_BIA_168_1_1_b_ii

abbrev CaseFacts := Findings (InsolvencyMatter)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.BiaDischarge.rule_BIA_168_1_1_b_ii.insolvencyCond.any (evalInsolvencyCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaDischarge.rule_BIA_168_1_1_b_ii x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Bankrupt one time before under the laws of Canada or of any prescribed jurisdiction" = true ∧
    x.premise "Discharge takes effect on the expiry of 36 months after the date of bankruptcy" = true ∧
    x.premise "No opposition filed before the automatic discharge takes effect" = true ∧
    x.candidate "A second-time bankrupt is otherwise automatically discharged on the expiry of 36 months after the date of bankruptcy, unless an opposition has been filed before the automatic discharge takes effect. Automatic discharge is an effect by operation of law; no rule kind names it, so it is carried as a definition of when the discharge takes effect. A bankrupt with two or more earlier bankruptcies has no automatic discharge under subsection 168.1(1)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaDischarge.rule_BIA_168_1_1_b_ii, and_assoc]

end rule_BIA_168_1_1_b_ii

namespace rule_BIA_168_1_2_S

abbrev CaseFacts := Findings (InsolvencyMatter)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.BiaDischarge.rule_BIA_168_1_2_S.insolvencyCond.any (evalInsolvencyCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaDischarge.rule_BIA_168_1_2_S x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual bankrupt" = true ∧
    x.premise "Before the bankrupt would otherwise be automatically discharged" = true ∧
    x.defeats "the bankrupt’s right to apply to the court for a discharge" = false ∧
    x.candidate "Subsection 168.1(1) does not prevent a bankrupt from applying to the court for a discharge before the bankrupt would otherwise be automatically discharged." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaDischarge.rule_BIA_168_1_2_S, and_assoc]

end rule_BIA_168_1_2_S

namespace rule_BIA_168_1_2_C

abbrev CaseFacts := Findings (InsolvencyMatter)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.BiaDischarge.rule_BIA_168_1_2_C.insolvencyCond.any (evalInsolvencyCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaDischarge.rule_BIA_168_1_2_C x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The bankrupt has applied to the court for a discharge before the automatic discharge" = true ∧
    x.defeats "168.1(1)" = false ∧
    x.candidate "Subsection 168.1(1) ceases to apply to a bankrupt who applies to the court for a discharge." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaDischarge.rule_BIA_168_1_2_C, and_assoc]

end rule_BIA_168_1_2_C

namespace rule_BIA_168_1_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaDischarge.rule_BIA_168_1_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The bankrupt is an individual who has never before been bankrupt under the laws of Canada or of any prescribed jurisdiction" = true ∧
    x.premise "To the extent the provisions are not inconsistent with section 168.1" = true ∧
    x.premise "Whether or not the bankrupt applies for a discharge under subsection 168.1(2)" = true ∧
    x.defeats "the provisions of this Act concerning the discharge of bankrupts to the extent they are inconsistent with section 168.1" = false ∧
    x.candidate "The Act's provisions on discharge apply to a first-time individual bankrupt, whether or not the bankrupt applies for a discharge, to the extent they are not inconsistent with section 168.1." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaDischarge.rule_BIA_168_1_3, and_assoc]

end rule_BIA_168_1_3

namespace rule_BIA_168_1_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaDischarge.rule_BIA_168_1_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.premise "Not less than 15 days before the date of the automatic discharge" = true ∧
    x.premise "In the prescribed form" = true ∧
    x.premise "To the Superintendent, the bankrupt and every creditor who has proved a claim" = true ∧
    x.performed "At least 15 days before a bankrupt's automatic discharge, the trustee must give notice of the impending discharge, in the prescribed form, to the Superintendent, the bankrupt and every creditor who has proved a claim, at the creditor's latest known address." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaDischarge.rule_BIA_168_1_4, and_assoc]

end rule_BIA_168_1_4

namespace rule_BIA_168_1_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaDischarge.rule_BIA_168_1_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "For all purposes" = true ∧
    x.candidate "An automatic discharge is deemed, for all purposes, to be an absolute and immediate order of discharge." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaDischarge.rule_BIA_168_1_5, and_assoc]

end rule_BIA_168_1_5

namespace rule_BIA_168_1_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaDischarge.rule_BIA_168_1_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.premise "Without delay after the bankrupt has been automatically discharged" = true ∧
    x.premise "In the prescribed form" = true ∧
    x.defeats "178(1)" = false ∧
    x.performed "Without delay after an automatic discharge, the trustee must issue the discharged bankrupt a certificate, in the prescribed form, declaring that the bankrupt is discharged and released from all debts except those referred to in subsection 178(1)." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaDischarge.rule_BIA_168_1_6, and_assoc]

end rule_BIA_168_1_6

namespace rule_BIA_168_1_6_B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaDischarge.rule_BIA_168_1_6_B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.premise "A certificate has been issued under subsection 168.1(6)" = true ∧
    x.performed "The trustee must send a copy of the certificate to the Superintendent." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaDischarge.rule_BIA_168_1_6_B, and_assoc]

end rule_BIA_168_1_6_B

namespace rule_BIA_168_2_1_a

abbrev CaseFacts := Findings (InsolvencyMatter)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.BiaDischarge.rule_BIA_168_2_1_a.insolvencyCond.any (evalInsolvencyCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaDischarge.rule_BIA_168_2_1_a x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Superintendent" = true ∧
    x.premise "The Superintendent opposes the automatic discharge of an individual bankrupt" = true ∧
    x.premise "Before the automatic discharge would otherwise take effect" = true ∧
    x.premise "Notice together with the grounds" = true ∧
    x.performed "If the Superintendent opposes an automatic discharge, the Superintendent must give notice of the opposition and its grounds to the trustee and the bankrupt before the automatic discharge would otherwise take effect." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaDischarge.rule_BIA_168_2_1_a, and_assoc]

end rule_BIA_168_2_1_a

namespace rule_BIA_168_2_1_b

abbrev CaseFacts := Findings (InsolvencyMatter)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.BiaDischarge.rule_BIA_168_2_1_b.insolvencyCond.any (evalInsolvencyCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaDischarge.rule_BIA_168_2_1_b x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a creditor" = true ∧
    x.premise "The creditor opposes the automatic discharge of an individual bankrupt" = true ∧
    x.premise "Before the automatic discharge would otherwise take effect" = true ∧
    x.premise "Notice together with the grounds" = true ∧
    x.performed "If a creditor opposes an automatic discharge, the creditor must give notice of the opposition and its grounds to the Superintendent, the trustee and the bankrupt before the automatic discharge would otherwise take effect." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaDischarge.rule_BIA_168_2_1_b, and_assoc]

end rule_BIA_168_2_1_b

namespace rule_BIA_168_2_1_c

abbrev CaseFacts := Findings (InsolvencyMatter)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.BiaDischarge.rule_BIA_168_2_1_c.insolvencyCond.any (evalInsolvencyCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaDischarge.rule_BIA_168_2_1_c x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.premise "The trustee opposes the automatic discharge of an individual bankrupt" = true ∧
    x.premise "Before the automatic discharge would otherwise take effect" = true ∧
    x.premise "In the prescribed form and manner, together with the grounds" = true ∧
    x.performed "If the trustee opposes an automatic discharge, the trustee must give notice of the opposition in the prescribed form and manner, with its grounds, to the bankrupt and the Superintendent before the automatic discharge would otherwise take effect." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaDischarge.rule_BIA_168_2_1_c, and_assoc]

end rule_BIA_168_2_1_c

namespace rule_BIA_168_2_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaDischarge.rule_BIA_168_2_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.premise "The Superintendent, a creditor or the trustee opposes the automatic discharge" = true ∧
    x.premise "Unless the matter is to be dealt with by mediation under section 170.1" = true ∧
    x.premise "Without delay" = true ∧
    x.premise "Hearing within 30 days after the day the appointment is made, or at a later time fixed by the court at the bankrupt's or trustee's request" = true ∧
    x.defeats "170.1(1)" = false ∧
    x.performed "If the Superintendent, a creditor or the trustee opposes an automatic discharge, the trustee must, unless the matter is to be mediated under section 170.1, apply without delay to the court for an appointment for the hearing of the opposition in the manner of sections 169 to 176; the hearing must be held within 30 days after the appointment or at a later time the court fixes at the bankrupt's or trustee's request." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaDischarge.rule_BIA_168_2_2, and_assoc]

end rule_BIA_168_2_2

namespace rule_BIA_169_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaDischarge.rule_BIA_169_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The person is not a corporation" = true ∧
    x.premise "The person is not an individual in respect of whom subsection 168.1(1) applies" = true ∧
    x.defeats "168.1(1)" = false ∧
    x.candidate "A bankruptcy order against, or an assignment by, a person other than a corporation or an individual to whom subsection 168.1(1) applies operates as an application for discharge." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaDischarge.rule_BIA_169_1, and_assoc]

end rule_BIA_169_1

namespace rule_BIA_169_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaDischarge.rule_BIA_169_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.premise "The bankruptcy operates as an application for discharge under subsection 169(1)" = true ∧
    x.premise "Before the trustee proceeds to the trustee's own discharge" = true ∧
    x.premise "Not earlier than three months and not later than one year after the bankruptcy" = true ∧
    x.premise "On five days notice to the bankrupt" = true ∧
    x.premise "Hearing within 30 days after the appointment, or at another time fixed by the court at the bankrupt's or trustee's request" = true ∧
    x.performed "Before proceeding to the trustee's own discharge, and not earlier than three months nor later than one year after the bankruptcy of a person whose bankruptcy operates as an application for discharge, the trustee must, on five days notice to the bankrupt, apply to the court for an appointment for a hearing; the hearing must be held within 30 days after the appointment or at another time the court fixes at the bankrupt's or trustee's request." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaDischarge.rule_BIA_169_2, and_assoc]

end rule_BIA_169_2

namespace rule_BIA_169_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaDischarge.rule_BIA_169_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a bankrupt corporation" = true ∧
    x.premise "Unless it has satisfied the claims of its creditors in full" = true ∧
    x.performed "A bankrupt corporation may not apply for a discharge unless it has satisfied its creditors' claims in full." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaDischarge.rule_BIA_169_4, and_assoc]

end rule_BIA_169_4

namespace rule_BIA_169_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaDischarge.rule_BIA_169_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the court" = true ∧
    x.premise "Before issuing an appointment for hearing on an application for discharge" = true ∧
    x.premise "If requested by the trustee" = true ∧
    x.premise "As the court deems proper" = true ∧
    x.invoked "Before issuing an appointment for a discharge hearing, the court may, if the trustee requests it, require funds to be deposited with, or a guarantee given to, the trustee for the trustee's fees and disbursements on the application." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaDischarge.rule_BIA_169_5, and_assoc]

end rule_BIA_169_5

namespace rule_BIA_169_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaDischarge.rule_BIA_169_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.premise "The trustee has obtained or been served with an appointment for hearing an application for discharge" = true ∧
    x.premise "Not less than 15 days before the day appointed for the hearing" = true ∧
    x.premise "In the prescribed form and manner" = true ∧
    x.performed "On obtaining or being served with an appointment for a discharge hearing, the trustee must, at least 15 days before the hearing, send notice of it in the prescribed form and manner to the Superintendent, the bankrupt and every known creditor." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaDischarge.rule_BIA_169_6, and_assoc]

end rule_BIA_169_6

namespace rule_BIA_169_7

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaDischarge.rule_BIA_169_7 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the court" = true ∧
    x.premise "The trustee is not available to perform the duties required of a trustee on the bankrupt's application for discharge" = true ∧
    x.invoked "Where the trustee is not available to perform the trustee's duties on a bankrupt's application for discharge, the court may authorize another person to perform them and give the directions necessary to bring the application before the court." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaDischarge.rule_BIA_169_7, and_assoc]

end rule_BIA_169_7

namespace rule_BIA_170_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaDischarge.rule_BIA_170_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.premise "In the prescribed circumstances and at the prescribed times" = true ∧
    x.premise "In the prescribed form" = true ∧
    x.premise "Covers paragraphs (a) to (f)" = true ∧
    x.performed "The trustee must, in the prescribed circumstances and at the prescribed times, prepare a report in the prescribed form on the bankrupt's affairs, the causes of the bankruptcy, how the bankrupt has performed duties and obeyed court orders, the bankrupt's conduct before and after the date of the initial bankruptcy event, any conviction for an offence under the Act, and any other fact that would justify refusing an unconditional discharge. The date of the initial bankruptcy event (s. 2) is not encoded." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaDischarge.rule_BIA_170_1, and_assoc]

end rule_BIA_170_1

namespace rule_BIA_170_1_R

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaDischarge.rule_BIA_170_1_R x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the inspectors" = true ∧
    x.premise "Reasons must be given for disapproval" = true ∧
    x.performed "The trustee's report must be accompanied by a resolution of the inspectors declaring whether they approve or disapprove of it, with reasons if they disapprove." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaDischarge.rule_BIA_170_1_R, and_assoc]

end rule_BIA_170_1_R

namespace rule_BIA_170_2_A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaDischarge.rule_BIA_170_2_A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.premise "An application of the bankrupt for a discharge is pending" = true ∧
    x.premise "File in court not less than two days before the hearing" = true ∧
    x.premise "Copies not less than ten days before the hearing, to the Superintendent, the bankrupt and each creditor who requested a copy" = true ∧
    x.performed "Where a bankrupt's application for discharge is pending, the trustee must file the report in court at least two days, and send a copy to the Superintendent, the bankrupt and each creditor who requested one at least ten days, before the hearing." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaDischarge.rule_BIA_170_2_A, and_assoc]

end rule_BIA_170_2_A

namespace rule_BIA_170_2_B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaDischarge.rule_BIA_170_2_B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.premise "No application for discharge is pending" = true ∧
    x.premise "Before the trustee proceeds to the trustee's own discharge" = true ∧
    x.performed "In all other cases, the trustee must, before proceeding to the trustee's own discharge, file the report in court and send a copy to the Superintendent." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaDischarge.rule_BIA_170_2_B, and_assoc]

end rule_BIA_170_2_B

namespace rule_BIA_170_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaDischarge.rule_BIA_170_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Superintendent" = true ∧
    x.premise "On an application referred to in subsection 170(2)" = true ∧
    x.invoked "The Superintendent may make any further or other report to the court on a discharge application that the Superintendent thinks expedient." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaDischarge.rule_BIA_170_3, and_assoc]

end rule_BIA_170_3

namespace rule_BIA_170_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaDischarge.rule_BIA_170_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee or any creditor" = true ∧
    x.invoked "The trustee or any creditor may attend the court and be heard in person or by counsel." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaDischarge.rule_BIA_170_4, and_assoc]

end rule_BIA_170_4

namespace rule_BIA_170_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaDischarge.rule_BIA_170_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "For the purposes of the application referred to in subsection 170(2)" = true ∧
    x.candidate "On a discharge application, the trustee's report is evidence of the statements it contains." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaDischarge.rule_BIA_170_5, and_assoc]

end rule_BIA_170_5

namespace rule_BIA_170_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaDischarge.rule_BIA_170_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a bankrupt" = true ∧
    x.premise "The bankrupt intends to dispute a statement in the report" = true ∧
    x.premise "At or before the time appointed for the hearing" = true ∧
    x.premise "In writing" = true ∧
    x.performed "A bankrupt who intends to dispute a statement in the trustee's report must, at or before the hearing time, give the trustee written notice specifying the statements to be disputed." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaDischarge.rule_BIA_170_6, and_assoc]

end rule_BIA_170_6

namespace rule_BIA_170_7

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaDischarge.rule_BIA_170_7 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a creditor" = true ∧
    x.premise "The creditor intends to oppose on grounds other than those in the trustee's report" = true ∧
    x.premise "At or before the time appointed for the hearing" = true ∧
    x.performed "A creditor who intends to oppose the discharge on grounds other than those in the trustee's report must give notice of the opposition and its grounds to the trustee and the bankrupt at or before the hearing time." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaDischarge.rule_BIA_170_7, and_assoc]

end rule_BIA_170_7

namespace rule_BIA_170_1_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaDischarge.rule_BIA_170_1_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.premise "The bankrupt is an individual" = true ∧
    x.premise "Opposed by a creditor or the trustee" = true ∧
    x.premise "Solely on grounds referred to in either or both of paragraphs 173(1)(m) and (n)" = true ∧
    x.premise "Within five days after the day of the would-be automatic discharge, or any further time the official receiver allows" = true ∧
    x.premise "In the prescribed form" = true ∧
    x.performed "If a creditor or the trustee opposes an individual bankrupt's discharge solely on the grounds in paragraph 173(1)(m) or (n), or both, the trustee must send an application for mediation in the prescribed form to the official receiver within five days after the day the bankrupt would have been automatically discharged, or within any further time the official receiver allows." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaDischarge.rule_BIA_170_1_1, and_assoc]

end rule_BIA_170_1_1

namespace rule_BIA_170_1_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaDischarge.rule_BIA_170_1_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the parties to a mediation under s. 170.1" = true ∧
    x.premise "In accordance with prescribed procedures" = true ∧
    x.performed "A mediation must be conducted in accordance with the prescribed procedures, which are not encoded." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaDischarge.rule_BIA_170_1_2, and_assoc]

end rule_BIA_170_1_2

namespace rule_BIA_170_1_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaDischarge.rule_BIA_170_1_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.premise "The issues are not resolved by the mediation, or the bankrupt failed to comply with conditions established as a result of the mediation" = true ∧
    x.premise "Without delay" = true ∧
    x.premise "Hearing within 30 days after the appointment, or at a later time fixed by the court" = true ∧
    x.performed "If mediation does not resolve the issues, or the bankrupt fails to comply with conditions set by the mediation, the trustee must apply without delay to the court for an appointment for a hearing, to be held within 30 days after the appointment or at a later time the court fixes." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaDischarge.rule_BIA_170_1_3, and_assoc]

end rule_BIA_170_1_3

namespace rule_BIA_170_1_3_G

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaDischarge.rule_BIA_170_1_3_G x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "With any modifications that the circumstances require" = true ∧
    x.candidate "The provisions of Part VI on discharge applications to the court apply, with any modifications the circumstances require, to an application under subsection 170.1(3)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaDischarge.rule_BIA_170_1_3_G, and_assoc]

end rule_BIA_170_1_3_G

namespace rule_BIA_170_1_4_a

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaDischarge.rule_BIA_170_1_4_a x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.premise "The bankrupt complies with the conditions established as a result of the mediation" = true ∧
    x.premise "Without delay" = true ∧
    x.premise "In the prescribed form" = true ∧
    x.defeats "178(1)" = false ∧
    x.performed "If the bankrupt complies with the conditions set by the mediation, the trustee must without delay issue the bankrupt a certificate of discharge in the prescribed form releasing the bankrupt from debts other than those referred to in subsection 178(1)." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaDischarge.rule_BIA_170_1_4_a, and_assoc]

end rule_BIA_170_1_4_a

namespace rule_BIA_170_1_4_b

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaDischarge.rule_BIA_170_1_4_b x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.premise "The bankrupt complies with the conditions established as a result of the mediation" = true ∧
    x.premise "Without delay" = true ∧
    x.performed "The trustee must without delay send a copy of the certificate of discharge to the Superintendent." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaDischarge.rule_BIA_170_1_4_b, and_assoc]

end rule_BIA_170_1_4_b

namespace rule_BIA_170_1_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaDischarge.rule_BIA_170_1_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Documents contained in a file on the mediation of a matter" = true ∧
    x.candidate "Documents in a file on the mediation of a matter form part of the records referred to in subsection 11.1(2), which is not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaDischarge.rule_BIA_170_1_5, and_assoc]

end rule_BIA_170_1_5

namespace rule_BIA_171_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaDischarge.rule_BIA_171_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.premise "On a request by the Superintendent" = true ∧
    x.premise "Within two months after the trustee's appointment, or a longer period the Superintendent allows" = true ∧
    x.premise "In the prescribed form" = true ∧
    x.premise "The causes opinion is arrived at after consultation with the inspectors and other persons" = true ∧
    x.performed "On the Superintendent's request, the trustee must, within two months after appointment or a longer period the Superintendent allows, prepare in the prescribed form and file with the Superintendent a report setting out the debtor's name (and for a corporation, its directors and officers), where applicable the persons who in the trustee's opinion controlled the operations or were responsible for, or directed, most of the debtor's liabilities, whether the deficiency is accounted for or, if not, whether there is evidence of a substantial disappearance of property, the trustee's opinion on the probable causes of the bankruptcy from the listed causes (misfortune, inexperience, incompetence, carelessness, over-expansion, unwarranted speculation, gross negligence, fraud, other), and the facts relied on." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaDischarge.rule_BIA_171_1, and_assoc]

end rule_BIA_171_1

namespace rule_BIA_171_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaDischarge.rule_BIA_171_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.premise "Immediately" = true ∧
    x.premise "In the prescribed form" = true ∧
    x.premise "By prepaid registered or certified mail, in an envelope marked private and confidential" = true ∧
    x.performed "The trustee must immediately prepare, in the prescribed form, a separate report containing only the information under paragraphs 171(1)(a) and (b), and send a copy by prepaid registered or certified mail marked private and confidential to each person named under those paragraphs." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaDischarge.rule_BIA_171_2, and_assoc]

end rule_BIA_171_2

namespace rule_BIA_171_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaDischarge.rule_BIA_171_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.premise "After the expiration of two months from filing the report with the Superintendent" = true ∧
    x.premise "Not later than three months after that date" = true ∧
    x.performed "After two months, and not later than three months, from filing the report with the Superintendent, the trustee must file the separate report with the official receiver." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaDischarge.rule_BIA_171_3, and_assoc]

end rule_BIA_171_3

namespace rule_BIA_171_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaDischarge.rule_BIA_171_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.premise "Before the report is filed with the official receiver" = true ∧
    x.premise "The trustee is served with a copy of an application by a person named under paragraphs 171(1)(a) and (b) to alter the report or to dispense with the requirements of subsection 171(3)" = true ∧
    x.premise "Except as may be directed by the court" = true ∧
    x.performed "If, before filing with the official receiver, the trustee is served with a court application by a person named in the separate report to alter it or dispense with the filing, the trustee must not file the report except as the court directs." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaDischarge.rule_BIA_171_4, and_assoc]

end rule_BIA_171_4

namespace rule_BIA_171_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaDischarge.rule_BIA_171_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.premise "The report to be filed under subsection 171(3) has been altered on the direction of the court" = true ∧
    x.performed "Where the court has directed an alteration of the report to be filed with the official receiver, the trustee must inform the Superintendent of it." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaDischarge.rule_BIA_171_5, and_assoc]

end rule_BIA_171_5

namespace rule_BIA_171_5_B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaDischarge.rule_BIA_171_5_B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Superintendent" = true ∧
    x.premise "The trustee has informed the Superintendent of a court-directed alteration" = true ∧
    x.performed "The Superintendent must alter the trustee's report to the Superintendent accordingly." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaDischarge.rule_BIA_171_5_B, and_assoc]

end rule_BIA_171_5_B

namespace rule_BIA_171_6_A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaDischarge.rule_BIA_171_6_A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.premise "In good faith" = true ∧
    x.premise "Made or purporting to be made under section 171" = true ∧
    x.candidate "The trustee is not liable for statements made or opinions expressed in good faith under section 171." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaDischarge.rule_BIA_171_6_A, and_assoc]

end rule_BIA_171_6_A

namespace rule_BIA_171_6_B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaDischarge.rule_BIA_171_6_B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "any person" = true ∧
    x.premise "The publication or reference is made after the report is filed with the official receiver" = true ∧
    x.candidate "No person is liable for publishing, or referring to matters in, the trustee's report to the official receiver if done after the report is filed with the official receiver." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaDischarge.rule_BIA_171_6_B, and_assoc]

end rule_BIA_171_6_B

namespace rule_BIA_172_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaDischarge.rule_BIA_172_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the court" = true ∧
    x.premise "On the hearing of an application of a bankrupt for a discharge" = true ∧
    x.premise "Not a bankrupt referred to in section 172.1" = true ∧
    x.premise "One of paragraphs (a), (b), (c)" = true ∧
    x.defeats "172.1(1)" = false ∧
    x.invoked "On hearing a bankrupt's application for discharge, other than that of a personal income tax debtor under section 172.1, the court may grant or refuse an absolute order of discharge, suspend an absolute order for a specified time, or grant an order subject to terms or conditions about later earnings or income or after-acquired property." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaDischarge.rule_BIA_172_1, and_assoc]

end rule_BIA_172_1

namespace rule_BIA_172_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaDischarge.rule_BIA_172_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the court" = true ∧
    x.premise "Proof of any of the facts referred to in section 173" = true ∧
    x.premise "Proof may be given orally under oath, by affidavit or otherwise" = true ∧
    x.premise "One of paragraphs (a), (b), (c)" = true ∧
    x.performed "On proof of any of the facts in section 173 (orally under oath, by affidavit or otherwise), the court must refuse the discharge, suspend it for a period it thinks proper, or require the bankrupt, as a condition of discharge, to perform acts, pay money, consent to judgments or comply with other terms it directs." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaDischarge.rule_BIA_172_2, and_assoc]

end rule_BIA_172_2

namespace rule_BIA_172_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaDischarge.rule_BIA_172_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the court" = true ∧
    x.premise "At any time after one year after the date of the order" = true ∧
    x.premise "The bankrupt satisfies the court there is no reasonable probability of being in a position to comply with the terms" = true ∧
    x.invoked "If, more than one year after an order under section 172, the bankrupt satisfies the court there is no reasonable probability of being able to comply with its terms, the court may modify the terms of the order or of any substituted order as it thinks fit." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaDischarge.rule_BIA_172_3, and_assoc]

end rule_BIA_172_3

namespace rule_BIA_172_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaDischarge.rule_BIA_172_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the court" = true ∧
    x.invoked "The powers to suspend a discharge and to attach conditions to it may be exercised concurrently." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaDischarge.rule_BIA_172_4, and_assoc]

end rule_BIA_172_4

namespace rule_BIA_172_1_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaDischarge.rule_BIA_172_1_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the court" = true ∧
    x.premise "Personal income tax debt of $200,000 or more" = true ∧
    x.premise "Personal income tax debt of 75% or more of the bankrupt's total unsecured proven claims" = true ∧
    x.premise "Both conditions together" = true ∧
    x.performed "For a bankrupt who has $200,000 or more of personal income tax debt that is 75% or more of the bankrupt's total unsecured proven claims, the hearing of an application for a discharge may not be held before the expiry of the periods in paragraphs (a) to (c). Both thresholds are inclusive; they are tests, not computations, and are carried in conditions and amounts." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaDischarge.rule_BIA_172_1_1, and_assoc]

end rule_BIA_172_1_1

namespace rule_BIA_172_1_1_a_i

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaDischarge.rule_BIA_172_1_1_a_i x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the court" = true ∧
    x.premise "A bankrupt referred to in subsection 172.1(1)" = true ∧
    x.premise "Never before bankrupt under the laws of Canada or of any prescribed jurisdiction" = true ∧
    x.premise "Not required to make payments under section 68 at any time during those 9 months" = true ∧
    x.premise "Hearing not held before the expiry of 9 months after the date of bankruptcy" = true ∧
    x.performed "For a first-time bankrupt not required to make section 68 payments at any time in the first 9 months, the discharge hearing may not be held before 9 months after the date of bankruptcy. Payments under section 68 are the surplus income regime (block bia-surplus-income); the reference is a condition, not an override." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaDischarge.rule_BIA_172_1_1_a_i, and_assoc]

end rule_BIA_172_1_1_a_i

namespace rule_BIA_172_1_1_a_ii

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaDischarge.rule_BIA_172_1_1_a_ii x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the court" = true ∧
    x.premise "A bankrupt referred to in subsection 172.1(1)" = true ∧
    x.premise "Never before bankrupt under the laws of Canada or of any prescribed jurisdiction" = true ∧
    x.premise "In any other case than subparagraph (a)(i)" = true ∧
    x.premise "Hearing not held before the expiry of 21 months after the date of bankruptcy" = true ∧
    x.performed "For any other first-time bankrupt, the discharge hearing may not be held before 21 months after the date of bankruptcy." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaDischarge.rule_BIA_172_1_1_a_ii, and_assoc]

end rule_BIA_172_1_1_a_ii

namespace rule_BIA_172_1_1_b_i

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaDischarge.rule_BIA_172_1_1_b_i x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the court" = true ∧
    x.premise "A bankrupt referred to in subsection 172.1(1)" = true ∧
    x.premise "Bankrupt one time before under the laws of Canada or of any prescribed jurisdiction" = true ∧
    x.premise "Not required to make payments under section 68 at any time during those 24 months" = true ∧
    x.premise "Hearing not held before the expiry of 24 months after the date of bankruptcy" = true ∧
    x.performed "For a second-time bankrupt not required to make section 68 payments at any time in the first 24 months, the discharge hearing may not be held before 24 months after the date of bankruptcy. Payments under section 68 are the surplus income regime (block bia-surplus-income); the reference is a condition, not an override." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaDischarge.rule_BIA_172_1_1_b_i, and_assoc]

end rule_BIA_172_1_1_b_i

namespace rule_BIA_172_1_1_b_ii

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaDischarge.rule_BIA_172_1_1_b_ii x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the court" = true ∧
    x.premise "A bankrupt referred to in subsection 172.1(1)" = true ∧
    x.premise "Bankrupt one time before under the laws of Canada or of any prescribed jurisdiction" = true ∧
    x.premise "In any other case than subparagraph (b)(i)" = true ∧
    x.premise "Hearing not held before the expiry of 36 months after the date of bankruptcy" = true ∧
    x.performed "For any other second-time bankrupt, the discharge hearing may not be held before 36 months after the date of bankruptcy." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaDischarge.rule_BIA_172_1_1_b_ii, and_assoc]

end rule_BIA_172_1_1_b_ii

namespace rule_BIA_172_1_1_c

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaDischarge.rule_BIA_172_1_1_c x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the court" = true ∧
    x.premise "A bankrupt referred to in subsection 172.1(1)" = true ∧
    x.premise "Any bankrupt not within paragraph (a) or (b)" = true ∧
    x.premise "Hearing not held before the expiry of 36 months after the date of the bankruptcy" = true ∧
    x.performed "For any other bankrupt referred to in subsection 172.1(1), the discharge hearing may not be held before 36 months after the date of the bankruptcy." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaDischarge.rule_BIA_172_1_1_c, and_assoc]

end rule_BIA_172_1_1_c

namespace rule_BIA_172_1_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaDischarge.rule_BIA_172_1_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee" = true ∧
    x.premise "The bankrupt is referred to in subsection 172.1(1)" = true ∧
    x.premise "Before the trustee proceeds to the trustee's own discharge and before the first day the hearing could be held" = true ∧
    x.premise "On five days notice to the bankrupt" = true ∧
    x.performed "Before proceeding to the trustee's own discharge, and before the first day the hearing could be held, the trustee must, on five days notice to the bankrupt, apply to the court for an appointment for a hearing of a personal income tax debtor's discharge application." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaDischarge.rule_BIA_172_1_2, and_assoc]

end rule_BIA_172_1_2

namespace rule_BIA_172_1_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaDischarge.rule_BIA_172_1_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the court" = true ∧
    x.premise "On the hearing of an application for a discharge referred to in subsection 172.1(1)" = true ∧
    x.premise "One of paragraphs (a), (b), (c)" = true ∧
    x.defeats "172.1(4)" = false ∧
    x.performed "On hearing a personal income tax debtor's discharge application, the court must, subject to subsection 172.1(4), refuse the discharge, suspend it for a period it thinks proper, or require the bankrupt, as a condition of discharge, to perform acts, pay money, consent to judgments or comply with other terms it directs. An absolute discharge is not among the options." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaDischarge.rule_BIA_172_1_3, and_assoc]

end rule_BIA_172_1_3

namespace rule_BIA_172_1_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaDischarge.rule_BIA_172_1_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the court" = true ∧
    x.premise "(a) the circumstances of the bankrupt when the personal income tax debt was incurred" = true ∧
    x.premise "(b) the efforts, if any, made to pay the personal income tax debt" = true ∧
    x.premise "(c) whether payments were made on other debts while failing to make reasonable efforts to pay the personal income tax debt" = true ∧
    x.premise "(d) the bankrupt's financial prospects for the future" = true ∧
    x.performed "In deciding a personal income tax debtor's discharge application, the court must take into account the bankrupt's circumstances when the debt was incurred, the efforts made to pay it, whether other debts were paid while reasonable efforts to pay it were not made, and the bankrupt's future financial prospects." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaDischarge.rule_BIA_172_1_4, and_assoc]

end rule_BIA_172_1_4

namespace rule_BIA_172_1_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaDischarge.rule_BIA_172_1_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the court" = true ∧
    x.premise "The court makes an order suspending the discharge" = true ∧
    x.performed "If the court suspends the discharge, the order must require the bankrupt to file monthly income and expense statements with the trustee and to file all returns of income required by law." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaDischarge.rule_BIA_172_1_5, and_assoc]

end rule_BIA_172_1_5

namespace rule_BIA_172_1_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaDischarge.rule_BIA_172_1_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the court" = true ∧
    x.premise "At any time after one year after the day the order is made" = true ∧
    x.premise "The bankrupt satisfies the court there is no reasonable probability of being in a position to comply with the terms" = true ∧
    x.invoked "If, more than one year after an order under section 172.1, the bankrupt satisfies the court there is no reasonable probability of being able to comply with its terms, the court may modify the terms of the order or any substituted order as it thinks fit." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaDischarge.rule_BIA_172_1_6, and_assoc]

end rule_BIA_172_1_6

namespace rule_BIA_172_1_7

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaDischarge.rule_BIA_172_1_7 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the court" = true ∧
    x.invoked "The powers to suspend a discharge and to attach conditions to it may be exercised concurrently." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaDischarge.rule_BIA_172_1_7, and_assoc]

end rule_BIA_172_1_7

namespace rule_BIA_172_1_8

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaDischarge.rule_BIA_172_1_8 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "For the purpose of section 172.1" = true ∧
    x.premise "Includes interest, penalties and fines under the Income Tax Act or the provincial legislation" = true ∧
    x.premise "Excludes amounts for which the individual is or was liable as a director of a corporation for the corporation's obligation" = true ∧
    x.candidate "For section 172.1, personal income tax debt is the amount payable by an individual within the meaning of Income Tax Act subsection 223(1) without reference to its paragraphs (b) to (c), plus the amount payable under provincial legislation imposing a similar income tax on individuals, including interest, penalties and fines; it excludes an amount relating to a corporation's obligation for which the individual is liable as a director. ITA s. 223(1) is not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaDischarge.rule_BIA_172_1_8, and_assoc]

end rule_BIA_172_1_8

namespace rule_BIA_173_1_a

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaDischarge.rule_BIA_173_1_a x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Assets of a value below fifty cents on the dollar on the amount of the unsecured liabilities (strict: 'not of a value equal to')" = true ∧
    x.premise "Not where the bankrupt satisfies the court the shortfall arose from circumstances for which the bankrupt cannot justly be held responsible" = true ∧
    x.candidate "A fact under section 172: the bankrupt's assets are not worth fifty cents on the dollar of unsecured liabilities, unless the bankrupt satisfies the court that this arose from circumstances for which the bankrupt cannot justly be held responsible. The ratio is a test, not a computation; section 174 deems when it is met." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaDischarge.rule_BIA_173_1_a, and_assoc]

end rule_BIA_173_1_a

namespace rule_BIA_173_1_b

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaDischarge.rule_BIA_173_1_b x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Books usual and proper in the business carried on" = true ∧
    x.premise "Within the period from three years before the date of the initial bankruptcy event to the date of the bankruptcy, both dates included" = true ∧
    x.candidate "A fact under section 172: the bankrupt has omitted to keep usual and proper books of account sufficiently disclosing the business and financial position, from three years before the date of the initial bankruptcy event to the date of the bankruptcy, both included. The date of the initial bankruptcy event (s. 2) is not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaDischarge.rule_BIA_173_1_b, and_assoc]

end rule_BIA_173_1_b

namespace rule_BIA_173_1_c

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaDischarge.rule_BIA_173_1_c x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "After becoming aware of being insolvent" = true ∧
    x.candidate "A fact under section 172: the bankrupt continued to trade after becoming aware of being insolvent." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaDischarge.rule_BIA_173_1_c, and_assoc]

end rule_BIA_173_1_c

namespace rule_BIA_173_1_d

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaDischarge.rule_BIA_173_1_d x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "A fact under section 172: the bankrupt failed to account satisfactorily for a loss of assets or a deficiency of assets to meet liabilities." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaDischarge.rule_BIA_173_1_d, and_assoc]

end rule_BIA_173_1_d

namespace rule_BIA_173_1_e

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaDischarge.rule_BIA_173_1_e x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "A fact under section 172: the bankrupt brought on or contributed to the bankruptcy by rash and hazardous speculation, unjustifiable extravagance in living, gambling, or culpable neglect of business affairs." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaDischarge.rule_BIA_173_1_e, and_assoc]

end rule_BIA_173_1_e

namespace rule_BIA_173_1_f

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaDischarge.rule_BIA_173_1_f x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "A fact under section 172: the bankrupt put creditors to unnecessary expense by a frivolous or vexatious defence to an action properly brought." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaDischarge.rule_BIA_173_1_f, and_assoc]

end rule_BIA_173_1_f

namespace rule_BIA_173_1_g

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaDischarge.rule_BIA_173_1_g x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Within the period from three months before the date of the initial bankruptcy event to the date of the bankruptcy, both dates included" = true ∧
    x.candidate "A fact under section 172: within three months before the date of the initial bankruptcy event to the date of the bankruptcy, both included, the bankrupt incurred unjustifiable expense by bringing a frivolous or vexatious action. The date of the initial bankruptcy event (s. 2) is not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaDischarge.rule_BIA_173_1_g, and_assoc]

end rule_BIA_173_1_g

namespace rule_BIA_173_1_h

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaDischarge.rule_BIA_173_1_h x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Within the period from three months before the date of the initial bankruptcy event to the date of the bankruptcy, both dates included" = true ∧
    x.premise "When unable to pay debts as they became due" = true ∧
    x.candidate "A fact under section 172: within the same three-month window, when unable to pay debts as they became due, the bankrupt gave an undue preference to a creditor. The date of the initial bankruptcy event (s. 2) is not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaDischarge.rule_BIA_173_1_h, and_assoc]

end rule_BIA_173_1_h

namespace rule_BIA_173_1_i

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaDischarge.rule_BIA_173_1_i x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Within the period from three months before the date of the initial bankruptcy event to the date of the bankruptcy, both dates included" = true ∧
    x.candidate "A fact under section 172: within the same three-month window, the bankrupt incurred liabilities in order to make assets equal to fifty cents on the dollar of unsecured liabilities. The date of the initial bankruptcy event (s. 2) is not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaDischarge.rule_BIA_173_1_i, and_assoc]

end rule_BIA_173_1_i

namespace rule_BIA_173_1_j

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaDischarge.rule_BIA_173_1_j x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "A fact under section 172: the bankrupt has been bankrupt before or made a proposal to creditors." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaDischarge.rule_BIA_173_1_j, and_assoc]

end rule_BIA_173_1_j

namespace rule_BIA_173_1_k

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaDischarge.rule_BIA_173_1_k x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "A fact under section 172: the bankrupt has been guilty of fraud or fraudulent breach of trust." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaDischarge.rule_BIA_173_1_k, and_assoc]

end rule_BIA_173_1_k

namespace rule_BIA_173_1_l

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaDischarge.rule_BIA_173_1_l x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "A fact under section 172: the bankrupt committed an offence under the Act or any other statute in connection with the bankrupt's property, the bankruptcy or its proceedings." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaDischarge.rule_BIA_173_1_l, and_assoc]

end rule_BIA_173_1_l

namespace rule_BIA_173_1_m

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaDischarge.rule_BIA_173_1_m x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "A fact under section 172: the bankrupt failed to comply with a requirement to pay imposed under section 68. Payments under section 68 are the surplus income regime (block bia-surplus-income); the reference is a condition, not an override." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaDischarge.rule_BIA_173_1_m, and_assoc]

end rule_BIA_173_1_m

namespace rule_BIA_173_1_n

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaDischarge.rule_BIA_173_1_n x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The bankrupt could have made a viable proposal" = true ∧
    x.candidate "A fact under section 172: the bankrupt, having been able to make a viable proposal, chose bankruptcy instead as the means of resolving the debt." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaDischarge.rule_BIA_173_1_n, and_assoc]

end rule_BIA_173_1_n

namespace rule_BIA_173_1_o

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaDischarge.rule_BIA_173_1_o x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "A fact under section 172: the bankrupt failed to perform duties under the Act or to comply with a court order." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaDischarge.rule_BIA_173_1_o, and_assoc]

end rule_BIA_173_1_o

namespace rule_BIA_173_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaDischarge.rule_BIA_173_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a bankrupt whose principal occupation was farming" = true ∧
    x.premise "Principal occupation and means of livelihood on the date of the initial bankruptcy event was farming or the tillage of the soil" = true ∧
    x.defeats "173(1)(b)" = false ∧
    x.defeats "173(1)(c)" = false ∧
    x.candidate "Paragraphs 173(1)(b) and (c) do not apply to a discharge application by a bankrupt whose principal occupation and means of livelihood on the date of the initial bankruptcy event was farming or tillage of the soil. The date of the initial bankruptcy event (s. 2) is not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaDischarge.rule_BIA_173_2, and_assoc]

end rule_BIA_173_2

namespace rule_BIA_174

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaDischarge.rule_BIA_174 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "For the purposes of section 173" = true ∧
    x.premise "The court is satisfied the property has realized, is likely to realize or, with due care in realization, might have realized an amount equal to fifty cents on the dollar on the unsecured liabilities" = true ∧
    x.candidate "For section 173, the bankrupt's assets are deemed worth fifty cents on the dollar of unsecured liabilities when the court is satisfied that the property has realized, is likely to realize, or with due care might have realized, that amount." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaDischarge.rule_BIA_174, and_assoc]

end rule_BIA_174

namespace rule_BIA_175_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaDischarge.rule_BIA_175_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a discharged bankrupt" = true ∧
    x.premise "The bankrupt obtains from the court a discharge with a certificate that the bankruptcy was caused by misfortune without any misconduct on the bankrupt's part" = true ∧
    x.defeats "a statutory disqualification on account of bankruptcy (other statutes)" = false ∧
    x.candidate "A statutory disqualification on account of bankruptcy ceases when the bankrupt obtains a discharge with a certificate that the bankruptcy was caused by misfortune without misconduct. Which disqualifications exist is set by other statutes, not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaDischarge.rule_BIA_175_1, and_assoc]

end rule_BIA_175_1

namespace rule_BIA_175_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaDischarge.rule_BIA_175_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the court" = true ∧
    x.premise "If the court thinks fit" = true ∧
    x.invoked "The court may, if it thinks fit, grant the certificate mentioned in subsection 175(1)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaDischarge.rule_BIA_175_2, and_assoc]

end rule_BIA_175_2

namespace rule_BIA_175_2_A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaDischarge.rule_BIA_175_2_A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a bankrupt" = true ∧
    x.premise "The court has refused to grant the certificate" = true ∧
    x.invoked "A refusal to grant the certificate is subject to appeal." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaDischarge.rule_BIA_175_2_A, and_assoc]

end rule_BIA_175_2_A

namespace rule_BIA_176_1_a

abbrev CaseFacts := Findings (InsolvencyMatter)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.BiaDischarge.rule_BIA_176_1_a.insolvencyCond.any (evalInsolvencyCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaDischarge.rule_BIA_176_1_a x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a conditionally discharged bankrupt" = true ∧
    x.premise "The order was granted on terms or conditions or on the bankrupt consenting to judgment" = true ∧
    x.premise "Until the terms, conditions or judgment is satisfied" = true ∧
    x.performed "Where a discharge order is granted on terms or conditions or on the bankrupt consenting to judgment, the bankrupt must, until they are satisfied, give the trustee the information the trustee requires about earnings, after-acquired property and income." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaDischarge.rule_BIA_176_1_a, and_assoc]

end rule_BIA_176_1_a

namespace rule_BIA_176_1_b

abbrev CaseFacts := Findings (InsolvencyMatter)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.BiaDischarge.rule_BIA_176_1_b.insolvencyCond.any (evalInsolvencyCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaDischarge.rule_BIA_176_1_b x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a conditionally discharged bankrupt" = true ∧
    x.premise "The order was granted on terms or conditions or on the bankrupt consenting to judgment" = true ∧
    x.premise "Until the terms, conditions or judgment is satisfied" = true ∧
    x.premise "Not less than once a year" = true ∧
    x.premise "Verified under oath" = true ∧
    x.performed "The bankrupt must, at least once a year until the terms are satisfied, file in court and with the trustee a statement verified under oath of property and income acquired after the discharge order." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaDischarge.rule_BIA_176_1_b, and_assoc]

end rule_BIA_176_1_b

namespace rule_BIA_176_1_b_X

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaDischarge.rule_BIA_176_1_b_X x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the trustee or any creditor" = true ∧
    x.premise "The order was granted on terms or conditions or on the bankrupt consenting to judgment" = true ∧
    x.premise "Until the terms, conditions or judgment is satisfied" = true ∧
    x.invoked "The trustee or any creditor may require the bankrupt to attend for examination under oath on the statement or on the bankrupt's earnings, income, after-acquired property or dealings." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaDischarge.rule_BIA_176_1_b_X, and_assoc]

end rule_BIA_176_1_b_X

namespace rule_BIA_176_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaDischarge.rule_BIA_176_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the court" = true ∧
    x.premise "The bankrupt fails to give information or to file a statement as required by subsection 176(1), to attend for examination when required to do so, or to answer all questions fully and accurately with respect to the bankrupt's earnings, income, after-acquired property or dealings" = true ∧
    x.premise "On the application of the trustee or of any creditor" = true ∧
    x.invoked "Where the bankrupt fails to give information or to file a statement as required by subsection 176(1), to attend for examination when required to do so, or to answer all questions fully and accurately with respect to the bankrupt's earnings, income, after-acquired property or dealings, the court may, on the application of the trustee or a creditor, revoke the order of discharge." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaDischarge.rule_BIA_176_2, and_assoc]

end rule_BIA_176_2

namespace rule_BIA_176_3

abbrev CaseFacts := Findings (InsolvencyMatter)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.BiaDischarge.rule_BIA_176_3.insolvencyCond.any (evalInsolvencyCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaDischarge.rule_BIA_176_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a conditionally discharged bankrupt" = true ∧
    x.premise "A conditional order of discharge provides for payment of a further dividend or sum of money by the bankrupt" = true ∧
    x.performed "Where a conditional discharge provides for a further dividend or sum of money, all payments on it must be made to the trustee for distribution to the creditors." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaDischarge.rule_BIA_176_3, and_assoc]

end rule_BIA_176_3

namespace rule_BIA_178_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaDischarge.rule_BIA_178_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.performed "An order of discharge does not release the bankrupt from the debts and liabilities listed in paragraphs 178(1)(a) to (h)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaDischarge.rule_BIA_178_1, and_assoc]

end rule_BIA_178_1

namespace rule_BIA_178_1_a

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaDischarge.rule_BIA_178_1_a x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "For a fine, penalty, restitution order or other order similar in nature: imposed by a court in respect of an offence (EN) / infligée ou rendue par un tribunal (FR)" = true ∧
    x.premise "For a debt arising out of a recognizance or bail: in criminal or penal matters ('en matière pénale' in the enacted French text)" = true ∧
    x.candidate "Not released: (1) a fine, penalty, restitution order or similar order imposed by a court in respect of an offence (French omits 'in respect of an offence': 'infligée ou rendue par un tribunal'), or (2) a debt arising out of a recognizance or bail (French adds 'en matière pénale' for limb 2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaDischarge.rule_BIA_178_1_a, and_assoc]

end rule_BIA_178_1_a

namespace rule_BIA_178_1_a_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaDischarge.rule_BIA_178_1_a_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Damages awarded by a court in civil proceedings" = true ∧
    x.candidate "Not released: an award of damages by a court in civil proceedings for bodily harm intentionally inflicted, sexual assault, or wrongful death resulting from them." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaDischarge.rule_BIA_178_1_a_1, and_assoc]

end rule_BIA_178_1_a_1

namespace rule_BIA_178_1_b

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaDischarge.rule_BIA_178_1_b x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Not released: a debt or liability for alimony or alimentary pension." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaDischarge.rule_BIA_178_1_b, and_assoc]

end rule_BIA_178_1_b

namespace rule_BIA_178_1_c

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaDischarge.rule_BIA_178_1_c x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "For an agreement: the spouse, former spouse, former common-law partner or child is living apart from the bankrupt" = true ∧
    x.candidate "Not released: a debt or liability under a judicial decision establishing affiliation or about support or maintenance, or under an agreement for maintenance and support of a spouse, former spouse, former common-law partner or child living apart from the bankrupt." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaDischarge.rule_BIA_178_1_c, and_assoc]

end rule_BIA_178_1_c

namespace rule_BIA_178_1_d

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaDischarge.rule_BIA_178_1_d x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "While acting in a fiduciary capacity or, in Quebec, as a trustee or administrator of the property of others" = true ∧
    x.candidate "Not released: a debt or liability arising out of fraud, embezzlement, misappropriation or defalcation while acting in a fiduciary capacity or, in Quebec, as a trustee or administrator of the property of others." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaDischarge.rule_BIA_178_1_d, and_assoc]

end rule_BIA_178_1_d

namespace rule_BIA_178_1_e

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaDischarge.rule_BIA_178_1_e x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Not a debt or liability that arises from an equity claim" = true ∧
    x.candidate "Not released: a debt or liability resulting from obtaining property or services by false pretences or fraudulent misrepresentation, other than one arising from an equity claim (s. 2, not encoded)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaDischarge.rule_BIA_178_1_e, and_assoc]

end rule_BIA_178_1_e

namespace rule_BIA_178_1_f

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaDischarge.rule_BIA_178_1_f x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The claim was not disclosed to the trustee" = true ∧
    x.premise "Not where the creditor had notice or knowledge of the bankruptcy and failed to take reasonable action to prove the claim" = true ∧
    x.candidate "Not released: liability for the dividend a creditor would have received on a provable claim not disclosed to the trustee, unless the creditor had notice or knowledge of the bankruptcy and failed to take reasonable action to prove the claim." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaDischarge.rule_BIA_178_1_f, and_assoc]

end rule_BIA_178_1_f

namespace rule_BIA_178_1_g

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaDischarge.rule_BIA_178_1_g x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The date of bankruptcy occurred before the bankrupt ceased to be a full- or part-time student under the applicable Act or enactment, or within seven years after that date" = true ∧
    x.candidate "Not released: a debt or obligation for a student loan under the Canada Student Loans Act, the Canada Student Financial Assistance Act or a provincial student loan enactment, where the date of bankruptcy was before the bankrupt ceased to be a full- or part-time student, or within seven years after. The student loan statutes, including when a person ceases to be a student under them, are not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaDischarge.rule_BIA_178_1_g, and_assoc]

end rule_BIA_178_1_g

namespace rule_BIA_178_1_g_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaDischarge.rule_BIA_178_1_g_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The date of bankruptcy occurred before the bankrupt ceased to be an eligible apprentice under that Act, or within seven years after that date" = true ∧
    x.candidate "Not released: a debt or obligation for a loan under the Apprentice Loans Act, where the date of bankruptcy was before the bankrupt ceased to be an eligible apprentice, or within seven years after. The Apprentice Loans Act, including its meaning of eligible apprentice, is not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaDischarge.rule_BIA_178_1_g_1, and_assoc]

end rule_BIA_178_1_g_1

namespace rule_BIA_178_1_h

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaDischarge.rule_BIA_178_1_h x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Not released: a debt for interest owed on an amount referred to in paragraphs 178(1)(a) to (g.1)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaDischarge.rule_BIA_178_1_h, and_assoc]

end rule_BIA_178_1_h

namespace rule_BIA_178_1_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaDischarge.rule_BIA_178_1_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the court" = true ∧
    x.premise "The bankrupt has a debt referred to in paragraph 178(1)(g) or (g.1). At any time after five years after the day on which the bankrupt ceases to be a full- or part-time student or eligible apprentice, as the case may be, under the applicable Act or enactment (French: 'depuis au moins cinq ans', at least five years; English: 'after five years'; exact boundary not resolved here)" = true ∧
    x.premise "On application" = true ∧
    x.premise "The court is satisfied that (a) the bankrupt has acted in good faith in connection with the bankrupt's liabilities under the debt; and (b) the bankrupt has and will continue to experience financial difficulty to such an extent that the bankrupt will be unable to pay the debt." = true ∧
    x.defeats "178(1)" = false ∧
    x.invoked "At any time after five years after the day on which a bankrupt with a debt referred to in paragraph 178(1)(g) or (g.1) ceases to be a full- or part-time student or an eligible apprentice, as the case may be, under the applicable Act or enactment, the court may, on application, order that subsection 178(1) does not apply to the debt, if satisfied that the bankrupt has acted in good faith in connection with the bankrupt's liabilities under the debt and has and will continue to experience financial difficulty to such an extent that the bankrupt will be unable to pay the debt. The statutory debt categories in paragraphs 178(1)(g) and (g.1), and the applicable-law student/apprentice eligibility reference, are not encoded. The English text says 'after five years'; the French text says 'depuis au moins cinq ans' (at least five years). This difference is recorded without resolving the exact boundary." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaDischarge.rule_BIA_178_1_1, and_assoc]

end rule_BIA_178_1_1

namespace rule_BIA_178_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.BiaDischarge.rule_BIA_178_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a discharged bankrupt" = true ∧
    x.defeats "178(1)" = false ∧
    x.candidate "Subject to subsection 178(1), an order of discharge releases the bankrupt from all claims provable in bankruptcy (s. 2, not encoded)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.BiaDischarge.rule_BIA_178_2, and_assoc]

end rule_BIA_178_2

end CaLaw.Semantics.NextOtherBiaDischarge
