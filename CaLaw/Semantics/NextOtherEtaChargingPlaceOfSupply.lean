import CaLaw.Rules.EtaChargingPlaceOfSupply
import CaLaw.Semantics.NextOther

namespace CaLaw.Semantics.NextOtherEtaChargingPlaceOfSupply
open CaLaw.Semantics.NextOther CaLaw.Rules
set_option maxRecDepth 8192
set_option maxHeartbeats 1000000

namespace rule_ETA_123_AMOUNT

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_AMOUNT x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “amount” means money, property, or a service, expressed in terms of the amount of money or the value in terms of money of the property or service." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_AMOUNT, and_assoc]

end rule_ETA_123_AMOUNT

namespace rule_ETA_123_BANK

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_BANK x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “bank” means a bank or an authorized foreign bank within the meaning of section 2 of the Bank Act (outside this block)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_BANK, and_assoc]

end rule_ETA_123_BANK

namespace rule_ETA_123_BUSINESS

abbrev CaseFacts := Findings (EtaPosCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_BUSINESS.etaPosCond.any (evalEtaPosCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_BUSINESS x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "excludes an office or employment" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “business” includes a profession, calling, trade, manufacture, or undertaking of any kind whatever (whether or not engaged in for profit), and any regular or continuous activity involving the supply of property by way of lease, licence, or similar arrangement, but excludes an office or employment (the s. 123(1) definition of 'office' is outside this block)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_BUSINESS, and_assoc]

end rule_ETA_123_BUSINESS

namespace rule_ETA_123_CAPITAL_PROPERTY

abbrev CaseFacts := Findings (EtaPosCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_CAPITAL_PROPERTY.etaPosCond.any (evalEtaPosCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_CAPITAL_PROPERTY x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "excludes Schedule II Class 12, 14, 14.1, and 44 property under the Income Tax Regulations" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “capital property” of a person means property that is (or would be if the person were an Income Tax Act taxpayer) capital property under the Income Tax Act, other than property in Class 12, 14, 14.1, or 44 of Schedule II to the Income Tax Regulations. External ITA and Regulations classes are outside this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_CAPITAL_PROPERTY, and_assoc]

end rule_ETA_123_CAPITAL_PROPERTY

namespace rule_ETA_123_CARRIER

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_CARRIER x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “carrier” means a person who supplies a freight transportation service within the meaning of subsection 1(1) of Part VII of Schedule VI. Schedule VI is outside this block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_CARRIER, and_assoc]

end rule_ETA_123_CARRIER

namespace rule_ETA_123_COMMERCIAL_ACTIVITY

abbrev CaseFacts := Findings (EtaPosCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_COMMERCIAL_ACTIVITY.etaPosCond.any (evalEtaPosCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_COMMERCIAL_ACTIVITY x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a) business carried on by the person (excluding no-REOP business by individual, personal trust, or all-individual partnership), except to the extent to which the business involves making exempt supplies" = true ∧
    x.premise "(b) adventure or concern in the nature of trade (excluding no-REOP adventure/concern by individual, personal trust, or all-individual partnership), except to the extent to which the adventure or concern involves making exempt supplies" = true ∧
    x.premise "(c) making of a supply (other than an exempt supply) of real property of the person, including anything done in the course of or in connection with it" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “commercial activity” of a person means (a) a business carried on by the person (other than a no-REOP business carried on by an individual, personal trust, or all-individual partnership), except to the extent to which the business involves the making of exempt supplies by the person, (b) an adventure or concern of the person in the nature of trade (other than a no-REOP adventure/concern by an individual, personal trust, or all-individual partnership), except to the extent to which the adventure or concern involves the making of exempt supplies by the person, and (c) the making of a supply (other than an exempt supply) by the person of real property of the person, including anything done in the course of or in connection with making that supply. Schedule V is outside this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_COMMERCIAL_ACTIVITY, and_assoc]

end rule_ETA_123_COMMERCIAL_ACTIVITY

namespace rule_ETA_123_CONSIDERATION

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_CONSIDERATION x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “consideration” includes any amount that is payable for a supply by operation of law." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_CONSIDERATION, and_assoc]

end rule_ETA_123_CONSIDERATION

namespace rule_ETA_123_CONVENTION

abbrev CaseFacts := Findings (EtaPosCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_CONVENTION.etaPosCond.any (evalEtaPosCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_CONVENTION x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "formal meeting or assembly not open to the general public" = true ∧
    x.premise "excludes principal purposes (a) amusement/entertainment/recreation, (b) contests/games of chance, (c) transacting the business of the convenor or attendees at a public trade show or outside a trade show" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “convention” means a formal meeting or assembly not open to the general public, excluding meetings whose principal purpose is (a) amusement, entertainment, or recreation, (b) contests or games of chance, or (c) transacting the business of the convenor or attendees (at a public trade show or outside a trade show). Note: FR reads 'réaliser des affaires', signaling ordinary business sense rather than the s. 123(1) defined term 'entreprise'." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_CONVENTION, and_assoc]

end rule_ETA_123_CONVENTION

namespace rule_ETA_123_CONV_FACILITY

abbrev CaseFacts := Findings (EtaPosCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_CONV_FACILITY.etaPosCond.any (evalEtaPosCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_CONV_FACILITY x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "real property acquired by way of lease, licence, or similar arrangement by the sponsor or organizer of a convention" = true ∧
    x.premise "for use exclusively as the site for the convention" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “convention facility” means real property acquired by way of lease, licence, or similar arrangement by the sponsor or organizer of a convention for use exclusively as the site for the convention." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_CONV_FACILITY, and_assoc]

end rule_ETA_123_CONV_FACILITY

namespace rule_ETA_123_COURIER

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_COURIER x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “courier” has the meaning assigned by subsection 2(1) of the Customs Act (disapplied for Schedule IX by Schedule IX, Part I, s. 5). The Customs Act is outside this block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_COURIER, and_assoc]

end rule_ETA_123_COURIER

namespace rule_ETA_123_DESIG_MUNI_PROP

abbrev CaseFacts := Findings (EtaPosCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_DESIG_MUNI_PROP.etaPosCond.any (evalEtaPosCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_DESIG_MUNI_PROP x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a) property of a person who is at any time designated to be a municipality for s. 259" = true ∧
    x.premise "(b) intended at that time to be consumed, used, or supplied in designated activities and otherwise than exclusively in non-designated activities" = true ∧
    x.premise "(c) in respect of the property or an improvement to it, an amount included in total tax charged under s. 259(1) 'non-creditable tax charged' para. (a) is (i) tax on supply/importation/bringing into participating province at that time, (ii) amount deemed paid/collected at that time, (iii) s. 129(7) addition on branch/division becoming small supplier division at that time, or (iv) s. 171(4)(b) addition on ceasing at that time to be a registrant" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “designated municipal property” means property (a) of a person who is at any time designated as a municipality for s. 259, (b) that the person intended at that time to consume, use, or supply in designated activities (and otherwise than exclusively in non-designated activities), and (c) in respect of which, or of an improvement to which, an amount included in total tax charged under s. 259(1) 'non-creditable tax charged' para. (a) is (i) tax on a supply to, or importation or bringing into a participating province by, the person at that time, (ii) an amount deemed paid or collected at that time by the person, (iii) an amount added under s. 129(7) on a branch/division becoming a small supplier division at that time, or (iv) an amount added under s. 171(4)(b) on ceasing at that time to be a registrant. Sections 129, 171, and 259 are outside this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_DESIG_MUNI_PROP, and_assoc]

end rule_ETA_123_DESIG_MUNI_PROP

namespace rule_ETA_123_EMISSION_ALLOWANCE

abbrev CaseFacts := Findings (EtaPosCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_EMISSION_ALLOWANCE.etaPosCond.any (evalEtaPosCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_EMISSION_ALLOWANCE x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a) non-prescribed allowance, credit, or similar instrument satisfying all three cumulative limbs: (i) issued/created by or on behalf of a regulator (a government, a government of a foreign country, a government of a political subdivision of a country, a supranational organization, or an international organization) or a board/commission/body established by or an agency of a regulator, (ii) usable to satisfy a requirement under a scheme or arrangement implemented by, or on behalf of, a regulator to regulate greenhouse gas emissions or a prescribed scheme or arrangement, AND (iii) represents a specific quantity of greenhouse gas emissions expressed as carbon dioxide equivalent" = true ∧
    x.premise "OR (b) prescribed property" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “emission allowance” means (a) an allowance, credit, or similar instrument (other than a prescribed allowance, credit, or instrument) that (i) is issued or created by or on behalf of (A) a government (Her Majesty in right of Canada or a province), a government of a foreign country, a government of a political subdivision of a country, a supranational organization, or an international organization (each a 'regulator'), (B) a board, commission, or other body established by a regulator, or (C) an agency of a regulator, AND (ii) can be used to satisfy a requirement under a scheme or arrangement implemented by, or on behalf of, a regulator to regulate greenhouse gas emissions or a prescribed scheme or arrangement, AND (iii) represents a specific quantity of greenhouse gas emissions expressed as carbon dioxide equivalent; or (b) prescribed property. Prescribed regulations and the s. 123(1) definition of 'government' are outside this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_EMISSION_ALLOWANCE, and_assoc]

end rule_ETA_123_EMISSION_ALLOWANCE

namespace rule_ETA_123_EXCLUSIVE

abbrev CaseFacts := Findings (EtaPosCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_EXCLUSIVE.etaPosCond.any (evalEtaPosCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_EXCLUSIVE x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a) non-financial institution -> all or substantially all of consumption, use, or supply" = true ∧
    x.premise "(b) financial institution -> all of consumption, use, or supply" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “exclusive” means (a) for consumption, use, or supply of property or a service by a non-financial institution, all or substantially all of it, and (b) for a financial institution, all of it. Note: whether this defined adjective governs the adverb 'exclusively' (FR 'exclusivement') in operative provisions is a noted interpretive link. 'Financial institution' is outside this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_EXCLUSIVE, and_assoc]

end rule_ETA_123_EXCLUSIVE

namespace rule_ETA_123_EXEMPT_SUPPLY

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_EXEMPT_SUPPLY x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “exempt supply” means a supply included in Schedule V (outside this block)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_EXEMPT_SUPPLY, and_assoc]

end rule_ETA_123_EXEMPT_SUPPLY

namespace rule_ETA_123_FLOATING_HOME

abbrev CaseFacts := Findings (EtaPosCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_FLOATING_HOME.etaPosCond.any (evalEtaPosCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_FLOATING_HOME x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "excludes freestanding appliances or furniture sold with the structure and self-propelled structures" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “floating home” means a structure composed of a floating platform and a permanently affixed residential building, excluding freestanding appliances/furniture sold with it and any self-propelled (or readily adaptable for self-propulsion) structure." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_FLOATING_HOME, and_assoc]

end rule_ETA_123_FLOATING_HOME

namespace rule_ETA_123_IMPROVEMENT

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_IMPROVEMENT x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “improvement” in respect of property of a person means any property or service supplied to, or goods imported by, the person to improve the property, to the extent the consideration paid/payable or value of the goods is (or would be if an Income Tax Act taxpayer) included in determining the cost or, for capital property, the adjusted cost base under the Income Tax Act (outside this block)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_IMPROVEMENT, and_assoc]

end rule_ETA_123_IMPROVEMENT

namespace rule_ETA_123_INDIVIDUAL

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_INDIVIDUAL x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “individual” means a natural person (English version only — 'Version anglaise seulement' in the bilingual statute)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_INDIVIDUAL, and_assoc]

end rule_ETA_123_INDIVIDUAL

namespace rule_ETA_123_INVOICE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_INVOICE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “invoice” includes a statement of account, a bill, any other similar record regardless of form or characteristics, and a cash register slip or receipt." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_INVOICE, and_assoc]

end rule_ETA_123_INVOICE

namespace rule_ETA_123_MINISTER

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_MINISTER x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “Minister” means the Minister of National Revenue." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_MINISTER, and_assoc]

end rule_ETA_123_MINISTER

namespace rule_ETA_123_MOBILE_HOME

abbrev CaseFacts := Findings (EtaPosCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_MOBILE_HOME.etaPosCond.any (evalEtaPosCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_MOBILE_HOME x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "excludes travel trailers, motor homes, camping trailers, and other recreational vehicles or trailers" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “mobile home” means a completed or substantially completed residential building equipped with complete plumbing, electrical, and heating facilities designed to be moved to a site for installation on a foundation and connection to service facilities, excluding travel trailers, motor homes, camping trailers, or other recreational vehicles/trailers." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_MOBILE_HOME, and_assoc]

end rule_ETA_123_MOBILE_HOME

namespace rule_ETA_123_MONTH

abbrev CaseFacts := Findings (EtaPosCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_MONTH.etaPosCond.any (evalEtaPosCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_MONTH x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a) ends on the day immediately before the same calendar day in the next calendar month" = true ∧
    x.premise "(b) if next calendar month has no such day -> ends on the last day of that next calendar month" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “month” means a period beginning on a particular day in a calendar month and ending on (a) the day immediately before the same calendar number in the next calendar month, or (b) where the next calendar month has no such day, the last day of that next calendar month." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_MONTH, and_assoc]

end rule_ETA_123_MONTH

namespace rule_ETA_123_MUNICIPALITY

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_MUNICIPALITY x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “municipality” means (a) an incorporated city, town, village, metropolitan authority, township, district, county, rural municipality, or other incorporated municipal body, and (b) any other local authority determined by the Minister to be a municipality for Part IX." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_MUNICIPALITY, and_assoc]

end rule_ETA_123_MUNICIPALITY

namespace rule_ETA_123_NEW_HVAT_SYSTEM

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_NEW_HVAT_SYSTEM x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “new harmonized value-added tax system” has the same meaning as in subsection 277.1(1) (outside this block)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_NEW_HVAT_SYSTEM, and_assoc]

end rule_ETA_123_NEW_HVAT_SYSTEM

namespace rule_ETA_123_NL_OFFSHORE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_NL_OFFSHORE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “Newfoundland offshore area” means the offshore area defined in section 2 of the Canada–Newfoundland and Labrador Atlantic Accord Implementation and Offshore Renewable Energy Management Act (outside this block)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_NL_OFFSHORE, and_assoc]

end rule_ETA_123_NL_OFFSHORE

namespace rule_ETA_123_NON_PARTICIPATING

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_NON_PARTICIPATING x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “non-participating province” means (a) a province that is not a participating province, or (b) another area in Canada that is outside the participating provinces." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_NON_PARTICIPATING, and_assoc]

end rule_ETA_123_NON_PARTICIPATING

namespace rule_ETA_123_NON_RESIDENT

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_NON_RESIDENT x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “non-resident” means not resident in Canada (residence deeming rules live in s. 132, outside this block)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_NON_RESIDENT, and_assoc]

end rule_ETA_123_NON_RESIDENT

namespace rule_ETA_123_NS_OFFSHORE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_NS_OFFSHORE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “Nova Scotia offshore area” means the offshore area defined in section 2 of the Canada–Nova Scotia Offshore Petroleum Resources Accord Implementation and Offshore Renewable Energy Management Act (outside this block)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_NS_OFFSHORE, and_assoc]

end rule_ETA_123_NS_OFFSHORE

namespace rule_ETA_123_OFFSHORE_ACTIVITY

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_OFFSHORE_ACTIVITY x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “offshore activity” means (a) in the Nova Scotia offshore area, an activity on which tax would be imposed under s. 212 of the Canada–Nova Scotia Offshore Petroleum Resources Accord Implementation and Offshore Renewable Energy Management Act if Part IX were a Consumption Tax Act under s. 211, and (b) in the Newfoundland offshore area, the parallel activity under ss. 207 and 206 of the Canada–Newfoundland and Labrador Atlantic Accord Implementation and Offshore Renewable Energy Management Act. Both Accord Acts are outside this block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_OFFSHORE_ACTIVITY, and_assoc]

end rule_ETA_123_OFFSHORE_ACTIVITY

namespace rule_ETA_123_PARTICIPATING_PROV

abbrev CaseFacts := Findings (EtaPosCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_PARTICIPATING_PROV.etaPosCond.any (evalEtaPosCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_PARTICIPATING_PROV x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a) Schedule VIII province or area (ON, NS, NB, NL; NS and NL offshore areas only to the extent offshore activities are carried on there)" = true ∧
    x.premise "(b) prescribed province with a sales tax harmonization agreement relating to the new harmonized value-added tax system" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “participating province” means (a) a province or area referred to in Schedule VIII (excluding the Nova Scotia and Newfoundland offshore areas except to the extent offshore activities are carried on there), and (b) if there is a sales tax harmonization agreement with the government of a province relating to the new harmonized value-added tax system and the province is a prescribed province, that province. Prescribed provinces under the Regulations are outside this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_PARTICIPATING_PROV, and_assoc]

end rule_ETA_123_PARTICIPATING_PROV

namespace rule_ETA_123_PE

abbrev CaseFacts := Findings (EtaPosCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_PE.etaPosCond.any (evalEtaPosCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_PE x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a) fixed place of business of the person through which the person makes supplies" = true ∧
    x.premise "(b) fixed place of business of another person (other than a broker, general commission agent, or other independent agent acting in the ordinary course of business) acting in Canada on behalf of the person through whom the person makes supplies in the ordinary course of business" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “permanent establishment” of a person means (a) a fixed place of business of the person (including a place of management, branch, office, factory, workshop, mine, oil/gas well, quarry, timberland, or other natural resource extraction site) through which the person makes supplies, or (b) a fixed place of business of another person (excluding a broker, general commission agent, or other independent agent acting in the ordinary course of business) acting in Canada on behalf of the person through whom the person makes supplies in the ordinary course of business." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_PE, and_assoc]

end rule_ETA_123_PE

namespace rule_ETA_123_PERSON

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_PERSON x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “person” means an individual, partnership, corporation, estate of a deceased individual, trust, or a body that is a society, union, club, association, commission, or other organization of any kind." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_PERSON, and_assoc]

end rule_ETA_123_PERSON

namespace rule_ETA_123_PERSONAL_PROPERTY

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_PERSONAL_PROPERTY x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “personal property” means property that is not real property." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_PERSONAL_PROPERTY, and_assoc]

end rule_ETA_123_PERSONAL_PROPERTY

namespace rule_ETA_123_PERSONAL_TRUST

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_PERSONAL_TRUST x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “personal trust” means (a) a testamentary trust, or (b) an inter vivos trust that is a personal trust within Income Tax Act s. 248(1) whose non-contingent beneficiaries are all individuals and whose contingent beneficiaries, if any, are all individuals, charities, or public institutions. ITA s. 248(1) and the s. 123(1) definitions of 'charity' and 'public institution' are outside this block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_PERSONAL_TRUST, and_assoc]

end rule_ETA_123_PERSONAL_TRUST

namespace rule_ETA_123_PLACE_OF_AMUSEMENT

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_PLACE_OF_AMUSEMENT x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “place of amusement” means any premises or place (whether or not enclosed) at or in any part of which is staged or held any (a) film, slide show, sound and light, or similar presentation, (b) artistic, literary, theatrical, musical, or other performance, entertainment, or exhibition, (c) fair, circus, menagerie, rodeo, or similar event, or (d) race, game of chance, athletic contest, or other contest or game, and includes a museum, historical site, zoo, wildlife or other park, place where bets are placed, and any place, structure, apparatus, machine, or device whose purpose is to provide any type of amusement or recreation." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_PLACE_OF_AMUSEMENT, and_assoc]

end rule_ETA_123_PLACE_OF_AMUSEMENT

namespace rule_ETA_123_PRESCRIBED

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_PRESCRIBED x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “prescribed” means (a) for a form or manner of filing, authorized by the Minister, (b) for information on a form, specified by the Minister, (c) for the manner of making/filing an election, authorized by the Minister, and (d) in any other case, prescribed by regulation or determined under rules prescribed by regulation. Bilingual note: English version only ('Version anglaise seulement'); French carries a separate French-only definition 'règlement' matching limb (d). Regulations and Ministerial forms are outside this block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_PRESCRIBED, and_assoc]

end rule_ETA_123_PRESCRIBED

namespace rule_ETA_123_PROPERTY

abbrev CaseFacts := Findings (EtaPosCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_PROPERTY.etaPosCond.any (evalEtaPosCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_PROPERTY x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "excludes money" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “property” means any property — real or personal, movable or immovable, tangible or intangible, corporeal or incorporeal — including a right or interest of any kind, a share, and a chose in action, but excluding money." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_PROPERTY, and_assoc]

end rule_ETA_123_PROPERTY

namespace rule_ETA_123_PROVINCE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_PROVINCE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “province” includes a participating province (bringing the Nova Scotia and Newfoundland offshore areas within 'made in a province' under s. 144.1 and Schedule IX to the extent offshore activities are carried on)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_PROVINCE, and_assoc]

end rule_ETA_123_PROVINCE

namespace rule_ETA_123_REAL_PROPERTY

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_REAL_PROPERTY x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “real property” includes (a) in Quebec, immovable property and every lease thereof, (b) elsewhere in Canada, messuages, lands, and tenements and every legal or equitable estate or interest in real property, and (c) a mobile home, a floating home, and any leasehold or proprietary interest therein (displaced solely for floating homes and mobile homes not affixed to land by s. 142(3) and Sch. IX Part I s. 2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_REAL_PROPERTY, and_assoc]

end rule_ETA_123_REAL_PROPERTY

namespace rule_ETA_123_RECIPIENT

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_RECIPIENT x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “recipient” of a supply means (a) where consideration is payable under an agreement, the person liable under the agreement to pay it, (b) otherwise where consideration is payable, the person liable to pay it, and (c) where no consideration is payable, the person to whom property is delivered/made available (sale), possession/use is given/made available (non-sale), or the service is rendered; any reference to a person to whom a supply is made is read as a reference to the recipient." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_RECIPIENT, and_assoc]

end rule_ETA_123_RECIPIENT

namespace rule_ETA_123_REGISTRANT

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_REGISTRANT x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “registrant” means a person who is registered, or who is required to be registered, under Subdivision D of Division V (registration rules in eta-registration-filing, outside this block)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_REGISTRANT, and_assoc]

end rule_ETA_123_REGISTRANT

namespace rule_ETA_123_RELATED_CONV

abbrev CaseFacts := Findings (EtaPosCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_RELATED_CONV.etaPosCond.any (evalEtaPosCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_RELATED_CONV x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "acquired, imported, or brought into a participating province by a person exclusively for consumption, use, or supply by the person in connection with a convention" = true ∧
    x.premise "excludes (a) transportation services except a chartered service acquired by the person solely to transport attendees between convention facilities, attendees' lodging, or transportation terminals" = true ∧
    x.premise "excludes (b) entertainment and (c) (except for s. 167.2(1) and s. 252.4) property or services that are food or beverages or are supplied to the person under a contract for catering" = true ∧
    x.premise "excludes (d) property or services supplied by the person in connection with the convention for consideration separate from admission consideration, UNLESS the recipient of the supply is acquiring the property or services exclusively for consumption or use in the course of promoting, at the convention, property or services supplied by, or a business of, the recipient" = true ∧
    x.defeats "167.2(1)" = false ∧
    x.defeats "252.4" = false ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “related convention supplies” means property or services acquired, imported, or brought into a participating province by a person exclusively for consumption, use, or supply by the person in connection with a convention, excluding (a) transportation services, other than a chartered service acquired by the person solely to transport attendees between convention facilities, attendees' lodging, or transportation terminals, (b) entertainment, (c) except for the purposes of s. 167.2(1) and s. 252.4, property or services that are food or beverages or are supplied to the person under a contract for catering, and (d) property or services supplied by the person in connection with the convention for consideration separate from the convention admission, unless the recipient of the supply is acquiring the property or services exclusively for consumption or use in the course of promoting, at the convention, property or services supplied by, or a business of, the recipient. Bilingual divergence (R. v. Daoust escalation) in para. (d): official FR reads \"de biens ou de services fournis par lui ou par son entreprise\" (attaching \"par son entreprise\" to \"fournis\", narrowing promotion to goods or services supplied by the recipient or its business), whereas EN covers promoting \"property or services supplied by, or a business of, the recipient\" (supported at Step 2 by s. 167.2(2) EN and FR \"de son entreprise ou de biens ou de services qu’elle fournit\"); EN is provisionally encoded pending Layer 6 adjudication. Section 252.4 is outside this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_RELATED_CONV, and_assoc]

end rule_ETA_123_RELATED_CONV

namespace rule_ETA_123_REPORTING_PERIOD

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_REPORTING_PERIOD x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “reporting period” of a person means the reporting period of the person as determined under sections 211.18 and 245 to 251 (outside this block)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_REPORTING_PERIOD, and_assoc]

end rule_ETA_123_REPORTING_PERIOD

namespace rule_ETA_123_RES_COMPLEX

abbrev CaseFacts := Findings (EtaPosCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_RES_COMPLEX.etaPosCond.any (evalEtaPosCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_RES_COMPLEX x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "includes (a) building part with residential unit(s) plus reasonably necessary part of common areas/appurtenances/contiguous land for residential use and proportional subjacent land, (b) building part that is (i) whole/part of a semi-detached house, rowhouse unit, residential condo unit, or similar premises that is (or is intended to be) a separate parcel/division of real property owned (or intended to be owned) apart from other units AND (ii) a residential unit, with attributable reasonably necessary proportion of common areas/appurtenances/subjacent or contiguous land for residential use, (c) whole para. (a) building or subpara. (b)(i) premises owned by or supplied by sale to an individual and used primarily as residence of the individual, a related individual, or a former spouse/common-law partner (with para. (c)(i)-(ii) appurtenances/land for use/enjoyment of the building/unit), (d) mobile home with appurtenances and (if affixed to land other than a residential trailer park site for residential use) attributable reasonably necessary subjacent/contiguous land, or (e) floating home" = true ∧
    x.premise "excludes a building or part of a building that is a hotel, motel, inn, boarding house, lodging house, or similar premises (and attributable land/appurtenances) where the building is NOT described in para. (c) AND all or substantially all leases, licences, or similar arrangements under which residential units in the building or part are supplied provide (or are expected to provide) for continuous possession or use of < 60 days" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “residential complex” means (a) that part of a building in which one or more residential units are located, together with (i) that part of any common areas, other appurtenances to the building, and land immediately contiguous to the building that is reasonably necessary for the use and enjoyment of the building as a place of residence for individuals, and (ii) that proportion of the land subjacent to the building that that part of the building is of the whole building, (b) that part of a building that is (i) the whole or part of a semi-detached house, rowhouse unit, residential condominium unit, or other similar premises that is, or is intended to be, a separate parcel or other division of real property owned, or intended to be owned, apart from any other unit in the building, and (ii) a residential unit, together with that proportion of any common areas, other appurtenances to the building, and land subjacent or immediately contiguous to the building that is attributable to the unit and reasonably necessary for its use and enjoyment as a place of residence for individuals, (c) the whole of a para. (a) building, or the whole of a subpara. (b)(i) premises, owned by or supplied by way of sale to an individual and used primarily as a place of residence of the individual, a related individual, or a former spouse or common-law partner of the individual, together with (i) for a para. (a) building, any appurtenances to the building, the subjacent land, and that part of the immediately contiguous land that are reasonably necessary for the use and enjoyment of the building, and (ii) for a subpara. (b)(i) premises, that part of any common areas, other appurtenances to the building, and subjacent or immediately contiguous land that is attributable to the unit and reasonably necessary for its use and enjoyment, (d) a mobile home, together with any appurtenances and, where affixed to land (other than a site in a residential trailer park) for use and enjoyment as a place of residence for individuals, the attributable subjacent or immediately contiguous land reasonably necessary for that purpose, and (e) a floating home; EXCLUDING a building, or part of a building, that is a hotel, motel, inn, boarding house, lodging house, or other similar premises (and attributable land and appurtenances) where the building is not described in para. (c) and all or substantially all of the leases, licences, or similar arrangements under which residential units in the building or part are supplied provide, or are expected to provide, for periods of continuous possession or use of less than 60 days. ('common-law partner' and 'residential trailer park' (s. 123(1)), and 'related' persons (s. 126), are outside this block.)" = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_RES_COMPLEX, and_assoc]

end rule_ETA_123_RES_COMPLEX

namespace rule_ETA_123_RES_CONDO_UNIT

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_RES_CONDO_UNIT x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “residential condominium unit” means a residential complex that is (or is intended to be) a bounded space in a building designated or described as a separate unit on a registered condominium or strata lot plan or description, or a similar plan or description registered under the laws of a province, and includes any interest in land pertaining to ownership of the unit." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_RES_CONDO_UNIT, and_assoc]

end rule_ETA_123_RES_CONDO_UNIT

namespace rule_ETA_123_RES_UNIT

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_RES_UNIT x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “residential unit” means (a) a detached house, semi-detached house, rowhouse unit, condominium unit, mobile home, floating home, or apartment, (b) a suite or room in a hotel, motel, inn, boarding/lodging house, or student/seniors/disability/other residence, or (c) similar premises (or part thereof) that is (d) occupied by an individual as a residence or lodging, (e) supplied by lease/licence/similar arrangement for such occupancy, (f) vacant after last such occupancy/supply, or (g) never used/occupied but intended for such use." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_RES_UNIT, and_assoc]

end rule_ETA_123_RES_UNIT

namespace rule_ETA_123_SALE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_SALE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “sale” of property includes any transfer of ownership of the property and any transfer of possession under an agreement to transfer ownership." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_SALE, and_assoc]

end rule_ETA_123_SALE

namespace rule_ETA_123_HARMONIZATION_AGMT

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_HARMONIZATION_AGMT x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “sales tax harmonization agreement” has the same meaning as in subsection 2(1) of the Federal-Provincial Fiscal Arrangements Act (outside this block)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_HARMONIZATION_AGMT, and_assoc]

end rule_ETA_123_HARMONIZATION_AGMT

namespace rule_ETA_123_SERVICE

abbrev CaseFacts := Findings (EtaPosCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_SERVICE.etaPosCond.any (evalEtaPosCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_SERVICE x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "excludes (a) property, (b) money, and (c) anything that is supplied to an employer by a person who is or agrees to become an employee of the employer in the course of or in relation to the office or employment of that person" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “service” means anything other than (a) property, (b) money, and (c) anything that is supplied to an employer by a person who is or agrees to become an employee of the employer in the course of or in relation to the office or employment of that person ('money', 'employee', 'employer', and 'office' are outside this block)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_SERVICE, and_assoc]

end rule_ETA_123_SERVICE

namespace rule_ETA_123_SMALL_SUPPLIER

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_SMALL_SUPPLIER x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “small supplier” at any time means a person who is at that time a small supplier under section 148 or 148.1 (thresholds in eta-registration-filing, outside this block)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_SMALL_SUPPLIER, and_assoc]

end rule_ETA_123_SMALL_SUPPLIER

namespace rule_ETA_123_SPEC_MOTOR_VEH

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_SPEC_MOTOR_VEH x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “specified motor vehicle” means (a) goods that are, or would be if imported, classified under enumerated Customs Tariff Schedule I motor-vehicle headings/tariff items (not individually enumerated here; excluding heading 87.03 racing cars and prescribed vehicles), and (b) prescribed motor vehicles. Customs Tariff and regulations are outside this block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_SPEC_MOTOR_VEH, and_assoc]

end rule_ETA_123_SPEC_MOTOR_VEH

namespace rule_ETA_123_SPONSOR

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_SPONSOR x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “sponsor” of a convention means the person who convenes the convention and supplies admissions to it." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_SPONSOR, and_assoc]

end rule_ETA_123_SPONSOR

namespace rule_ETA_123_SUPPLIER

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_SUPPLIER x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “supplier” in respect of a supply means the person making the supply (English version only — 'Version anglaise seulement' in the bilingual statute)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_SUPPLIER, and_assoc]

end rule_ETA_123_SUPPLIER

namespace rule_ETA_123_SUPPLY

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_SUPPLY x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "sections 133 and 134" = false ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “supply” means, subject to sections 133 and 134, the provision of property or a service in any manner, including sale, transfer, barter, exchange, licence, rental, lease, gift, or disposition. Sections 133 and 134 are outside this block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_SUPPLY, and_assoc]

end rule_ETA_123_SUPPLY

namespace rule_ETA_123_TAX

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_TAX x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “tax” means tax payable under Part IX." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_TAX, and_assoc]

end rule_ETA_123_TAX

namespace rule_ETA_123_TAX_RATE

abbrev CaseFacts := Findings (EtaPosCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_TAX_RATE.etaPosCond.any (evalEtaPosCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_TAX_RATE x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a) harmonization agreement relating to new harmonized value-added tax system -> prescribed rate" = true ∧
    x.premise "(b) offshore area participating province -> prescribed rate" = true ∧
    x.premise "(c) absence of a prescribed rate for the participating province -> Schedule VIII statutory rate" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “tax rate” for or in relation to a participating province means (a) if there is a sales tax harmonization agreement with the province relating to the new harmonized value-added tax system, the rate prescribed for that province, (b) if the participating province is an offshore area referred to in the definition 'participating province', the rate prescribed for that offshore area, and (c) in the absence of a rate prescribed for the participating province, the rate set opposite its name in Schedule VIII (8%). Prescribed regulatory rates are outside this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_TAX_RATE, and_assoc]

end rule_ETA_123_TAX_RATE

namespace rule_ETA_123_TAXABLE_SUPPLY

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_TAXABLE_SUPPLY x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “taxable supply” means a supply that is made in the course of a commercial activity." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_TAXABLE_SUPPLY, and_assoc]

end rule_ETA_123_TAXABLE_SUPPLY

namespace rule_ETA_123_TELECOM_FACILITY

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_TELECOM_FACILITY x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “telecommunications facility” means any facility, apparatus, or other thing (including any wire, cable, radio, optical, or other electromagnetic system, or any similar technical system, or any part thereof) that is used or is capable of being used for telecommunications." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_TELECOM_FACILITY, and_assoc]

end rule_ETA_123_TELECOM_FACILITY

namespace rule_ETA_123_TELECOM_SERVICE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_TELECOM_SERVICE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “telecommunication service” means (a) emitting, transmitting, or receiving signs, signals, writing, images, sounds, or intelligence by wire, cable, radio, optical, electromagnetic, or similar technical system, or (b) making available for such emission, transmission, or reception telecommunications facilities of a person carrying on the business of supplying para. (a) services. Bilingual divergence (R. v. Daoust escalation) in para. (b): EN qualifies the person whose facilities are made available (\"telecommunications facilities of a person who carries on the business of supplying services referred to in paragraph (a)\"), whereas official FR qualifies the person making them available (\"le fait, pour une personne qui exploite une entreprise qui consiste à fournir des services visés à l’alinéa a), de mettre à la disposition de quiconque des installations de télécommunication\") without attaching that business qualification to whose facilities they are; neither text subsumes the other, and EN is provisionally encoded pending Layer 6 adjudication." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_TELECOM_SERVICE, and_assoc]

end rule_ETA_123_TELECOM_SERVICE

namespace rule_ETA_123_ZERO_RATED

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_ZERO_RATED x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “zero-rated supply” means a supply included in Schedule VI (outside this block)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_ZERO_RATED, and_assoc]

end rule_ETA_123_ZERO_RATED

namespace rule_ETA_123_2_CANADA

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_2_CANADA x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "123(3)" = false ∧
    x.candidate "Meaning of 'Canada' in Part IX: subject to s. 123(3), in Part IX 'Canada' includes (a) the sea bed and subsoil of submarine areas adjacent to Canada's coasts in respect of which Canada or a province may grant mineral exploration/exploitation rights, and (b) the seas and airspace above those submarine areas in respect of mineral exploration/exploitation activities." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_2_CANADA, and_assoc]

end rule_ETA_123_2_CANADA

namespace rule_ETA_123_3_CANADA

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_3_CANADA x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Meaning of 'Canada' in Division III: in or in respect of Division III (tax on importation of goods, outside this block), 'Canada' has the same meaning as in the Customs Act (outside this block)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_3_CANADA, and_assoc]

end rule_ETA_123_3_CANADA

namespace rule_ETA_123_4_SCHEDULES

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_4_SCHEDULES x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "Sch. VIII" = false ∧
    x.defeats "Sch. IX, Part I(1)" = false ∧
    x.defeats "Sch. IX, Part I(2)" = false ∧
    x.defeats "Sch. IX, Part I(3)" = false ∧
    x.defeats "Sch. IX, Part I(4)" = false ∧
    x.defeats "Sch. IX, Part I(5)" = false ∧
    x.defeats "Sch. IX, Part II(1)" = false ∧
    x.defeats "Sch. IX, Part II(2)" = false ∧
    x.defeats "Sch. IX, Part II(3)" = false ∧
    x.defeats "Sch. IX, Part II(4)" = false ∧
    x.defeats "Sch. IX, Part III(1)" = false ∧
    x.defeats "Sch. IX, Part III(2)" = false ∧
    x.defeats "Sch. IX, Part III(3)" = false ∧
    x.defeats "Sch. IX, Part IV(1)" = false ∧
    x.defeats "Sch. IX, Part IV(2)" = false ∧
    x.defeats "Sch. IX, Part IV(3)" = false ∧
    x.defeats "Sch. IX, Part V(1)" = false ∧
    x.defeats "Sch. IX, Part V(2)" = false ∧
    x.defeats "Sch. IX, Part V(3)" = false ∧
    x.defeats "Sch. IX, Part VI(1)" = false ∧
    x.defeats "Sch. IX, Part VI(2)" = false ∧
    x.defeats "Sch. IX, Part VI(3)" = false ∧
    x.defeats "Sch. IX, Part VI(4)" = false ∧
    x.defeats "Sch. IX, Part VI(4.1)" = false ∧
    x.defeats "Sch. IX, Part VI(5)" = false ∧
    x.defeats "Sch. IX, Part VII(1)" = false ∧
    x.defeats "Sch. IX, Part VII(2)" = false ∧
    x.defeats "Sch. IX, Part VII(3)" = false ∧
    x.defeats "Sch. IX, Part VII(4)" = false ∧
    x.defeats "Sch. IX, Part VIII(1)" = false ∧
    x.defeats "Sch. IX, Part VIII(2)" = false ∧
    x.defeats "Sch. IX, Part VIII(3)" = false ∧
    x.defeats "Sch. IX, Part IX(1)" = false ∧
    x.defeats "Sch. IX, Part IX(2)" = false ∧
    x.defeats "Sch. IX, Part IX(3)" = false ∧
    x.defeats "Schedules V, VI, VII, and X" = false ∧
    x.candidate "Application of Part IX provisions to Schedules V to X: any provision of Part IX that applies for the purposes of Part IX also applies for the purposes of Schedules V to X (carrying Part IX deeming and interpretive provisions into Schedules VIII and IX)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_123_4_SCHEDULES, and_assoc]

end rule_ETA_123_4_SCHEDULES

namespace rule_ETA_SCH8

abbrev CaseFacts := Findings (EtaPosCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH8.etaPosCond.any (evalEtaPosCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH8 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "every Schedule VIII rate below applies only in the absence of a prescribed rate under s. 123(1) 'tax rate' paras. (a)-(c)" = true ∧
    x.premise "item 1: Ontario = 8%" = true ∧
    x.premise "item 2: Nova Scotia = 8%" = true ∧
    x.premise "item 3: New Brunswick = 8%" = true ∧
    x.premise "item 5: Newfoundland and Labrador = 8%" = true ∧
    x.premise "item 6: Nova Scotia offshore area = 8% (participating only to the extent offshore activities are carried on)" = true ∧
    x.premise "item 7: Newfoundland offshore area = 8% (participating only to the extent offshore activities are carried on)" = true ∧
    x.candidate "Schedule VIII statutory participating provinces and default provincial tax rates: Ontario 8%, Nova Scotia 8%, New Brunswick 8%, Newfoundland and Labrador 8%, Nova Scotia offshore area 8%, and Newfoundland offshore area 8% (item 4 repealed, 2012, c. 19, s. 44). Under s. 123(1) 'tax rate' paras. (a), (b), and (c), EVERY Schedule VIII rate applies only in the absence of a rate prescribed for the participating province (including prescribed rates for agreement provinces under para. (a) and offshore areas under para. (b); prescribed regulatory rates are outside this block)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH8, and_assoc]

end rule_ETA_SCH8

namespace rule_ETA_142_1

abbrev CaseFacts := Findings (EtaPosCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_142_1.etaPosCond.any (evalEtaPosCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_142_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "alternative (a) sale of TPP that is, or is to be, delivered or made available in Canada to recipient" = true ∧
    x.premise "OR (b) non-sale supply of TPP with possession or use given or made available in Canada" = true ∧
    x.premise "OR (c) IPP that may be used in whole or part in Canada, or relates to Canadian real property, TPP ordinarily situated in Canada, or a service to be performed in Canada" = true ∧
    x.premise "OR (d) real property or service in relation to real property situated in Canada" = true ∧
    x.premise "OR (f) prescribed service" = true ∧
    x.premise "OR (g) any other service that is, or is to be, performed in whole or in part in Canada" = true ∧
    x.defeats "143(1)" = false ∧
    x.defeats "sections 144 and 179" = false ∧
    x.candidate "For the purposes of Part IX, general rule — supply deemed made in Canada: subject to ss. 143, 144, and 179, a supply is deemed made in Canada if (a) sale of TPP: is, or is to be, delivered or made available in Canada to recipient, (b) non-sale TPP: possession or use is given or made available in Canada, (c) IPP: may be used in whole or part in Canada OR relates to Canadian real property, TPP ordinarily situated in Canada, or a service to be performed in Canada, (d) real property or real-property service: real property situated in Canada, (f) prescribed service, or (g) any other service: is, or is to be, performed in whole or part in Canada (para. (e) repealed). Inbound overrides outside this block: s. 142.1(2) (telecommunication services); ss. 144 and 179 and prescribed services are also outside this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_142_1, and_assoc]

end rule_ETA_142_1

namespace rule_ETA_142_2

abbrev CaseFacts := Findings (EtaPosCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_142_2.etaPosCond.any (evalEtaPosCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_142_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "alternative (a) sale of TPP that is, or is to be, delivered or made available outside Canada" = true ∧
    x.premise "OR (b) non-sale TPP with possession or use given or made available outside Canada" = true ∧
    x.premise "OR (c) IPP that may not be used in Canada, or relates to foreign real property, TPP ordinarily situated outside Canada, or a service to be performed wholly outside Canada" = true ∧
    x.premise "OR (d) real property or service in relation to real property situated outside Canada" = true ∧
    x.premise "OR (f) prescribed service" = true ∧
    x.premise "OR (g) any other service that is, or is to be, performed wholly outside Canada" = true ∧
    x.candidate "For the purposes of Part IX, general rule — supply deemed made outside Canada: a supply is deemed made outside Canada if (a) sale of TPP: is, or is to be, delivered or made available outside Canada, (b) non-sale TPP: possession or use is given or made available outside Canada, (c) IPP: may not be used in Canada OR relates to foreign real property, TPP ordinarily situated outside Canada, or a service to be performed wholly outside Canada, (d) real property or real-property service: real property situated outside Canada, (f) prescribed service, or (g) any other service: is, or is to be, performed wholly outside Canada (para. (e) repealed). Inbound overrides outside this block: s. 142.1(2) (telecommunication services) and s. 143.1 (prescribed TPP by registered supplier)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_142_2, and_assoc]

end rule_ETA_142_2

namespace rule_ETA_142_3

abbrev CaseFacts := Findings (EtaPosCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_142_3.etaPosCond.any (evalEtaPosCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_142_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "applies for purposes of s. 142 to (a) a floating home and (b) a mobile home not affixed to land" = true ∧
    x.candidate "Mobile and floating homes under s. 142: for the purposes of s. 142, a floating home and a mobile home not affixed to land are each deemed to be tangible personal property and not real property (displacing s. 123(1) 'real property' para. (c) for s. 142)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_142_3, and_assoc]

end rule_ETA_142_3

namespace rule_ETA_143_1

abbrev CaseFacts := Findings (EtaPosCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_143_1.etaPosCond.any (evalEtaPosCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_143_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "supply of personal property or a service made in Canada by a non-resident person" = true ∧
    x.premise "does not apply if (a) made in course of business carried on in Canada, (b) registered under Subdiv. D of Div. V at the time of supply, (b.1) qualifying TPP supply under s. 211.1(1) where supplier is required under s. 211.22 to be registered under Subdiv. D of Div. V at the time of supply, or (c) admission to a place of amusement, seminar, activity, or event where the non-resident did not acquire the admission from another person" = true ∧
    x.defeats "142(1)" = false ∧
    x.candidate "For the purposes of Part IX, supply by a non-resident person: a supply of personal property or a service made in Canada by a non-resident person is deemed made outside Canada, unless (a) made in the course of a business carried on in Canada, (b) the supplier is registered under Subdivision D of Division V at the time the supply is made, (b.1) it is a s. 211.1(1) qualifying TPP supply and the supplier is required under s. 211.22 to be registered under Subdivision D of Division V at the time the supply is made, or (c) it is an admission to a place of amusement, seminar, activity, or event where the non-resident person did not acquire the admission from another person. Inbound override outside this block: s. 143.1; ss. 211.1(1) and 211.22 are also outside this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_143_1, and_assoc]

end rule_ETA_143_1

namespace rule_ETA_144_1

abbrev CaseFacts := Findings (EtaPosCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_144_1.etaPosCond.any (evalEtaPosCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_144_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "supply made in Canada and made in the province under Schedule IX -> deemed made in the province" = true ∧
    x.premise "any other case -> deemed made outside the province" = true ∧
    x.premise "supply made in Canada and not made in any participating province -> deemed made in a non-participating province" = true ∧
    x.candidate "Supply in a province (Schedule IX gateway): for Part IX, (1) a supply is deemed made in a province if it is made in Canada and is, under Schedule IX, made in the province; (2) it is deemed made outside the province in any other case; and (3) a supply made in Canada that is not made in any participating province is deemed made in a non-participating province." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_144_1, and_assoc]

end rule_ETA_144_1

namespace rule_ETA_SCH9_P1_1_LI

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P1_1_LI x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In Schedule IX, “lease interval” for a lease, licence, or similar arrangement has the same meaning as in s. 136.1 of the Act (outside this block)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P1_1_LI, and_assoc]

end rule_ETA_SCH9_P1_1_LI

namespace rule_ETA_SCH9_P1_1_PON

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P1_1_PON x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In Schedule IX, “place of negotiation” of a supply means the location of the supplier's permanent establishment at which the individual principally involved in negotiating for the supplier the agreement for the supply ordinarily works, or to which that individual ordinarily reports, in the performance of the individual's duties in relation to the activities of the supplier in the course of which the supply is made; negotiating includes the making or acceptance of an offer." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P1_1_PON, and_assoc]

end rule_ETA_SCH9_P1_1_PON

namespace rule_ETA_SCH9_P1_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P1_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In Schedule IX, a floating home and a mobile home not affixed to land are each deemed to be tangible personal property and not real property (displacing s. 123(1) 'real property' para. (c) for Schedule IX)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P1_2, and_assoc]

end rule_ETA_SCH9_P1_2

namespace rule_ETA_SCH9_P1_3

abbrev CaseFacts := Findings (EtaPosCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P1_3.etaPosCond.any (evalEtaPosCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P1_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "agreement for property or service entered into, but property is never delivered to the recipient or service is never performed" = true ∧
    x.candidate "In Schedule IX, where an agreement for property or a service is entered into but the property is never delivered to the recipient or the service is never performed, the property is deemed delivered or the service deemed performed where it was to be delivered or performed under the agreement." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P1_3, and_assoc]

end rule_ETA_SCH9_P1_3

namespace rule_ETA_SCH9_P1_4

abbrev CaseFacts := Findings (EtaPosCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P1_4.etaPosCond.any (evalEtaPosCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P1_4 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "for the purpose of determining under Schedule IX if a supply is made in a province, reference is made to the ordinary location of property" = true ∧
    x.premise "supplier and recipient mutually agree from time to time on what is to be the ordinary location of the property at the particular time" = true ∧
    x.candidate "In Schedule IX, where for determining under Schedule IX if a supply is made in a province reference is made to the ordinary location of property, and the supplier and recipient mutually agree from time to time on its ordinary location at a particular time, that agreed location is deemed to be its ordinary location at that time." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P1_4, and_assoc]

end rule_ETA_SCH9_P1_4

namespace rule_ETA_SCH9_P1_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P1_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "123(1)" = false ∧
    x.candidate "Disapplication of s. 123(1) 'courier' definition in Schedule IX: the definition 'courier' in s. 123(1) does not apply for the purposes of Schedule IX." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P1_5, and_assoc]

end rule_ETA_SCH9_P1_5

namespace rule_ETA_SCH9_P2_1

abbrev CaseFacts := Findings (EtaPosCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P2_1.etaPosCond.any (evalEtaPosCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P2_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "supplier delivers the TPP or makes it available in the province to the recipient" = true ∧
    x.defeats "Sch. IX, Part VI(3)" = false ∧
    x.candidate "Sale of tangible personal property in a province: subject to Schedule IX Part VI s. 3 (on-board supplies), a supply by way of sale of tangible personal property is made in a province if the supplier delivers the property or makes it available in the province to the recipient." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P2_1, and_assoc]

end rule_ETA_SCH9_P2_1

namespace rule_ETA_SCH9_P2_2

abbrev CaseFacts := Findings (EtaPosCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P2_2.etaPosCond.any (evalEtaPosCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P2_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a) supply under an agreement providing continuous possession or use <= 3 months -> delivered or made available in the province" = true ∧
    x.premise "(b)(i) in any other case, for a specified motor vehicle -> required to be registered in the province at time of supply" = true ∧
    x.premise "(b)(ii) in any other case, for other TPP -> ordinary location at time of supply is in the province" = true ∧
    x.candidate "Supply of tangible personal property otherwise than by way of sale in a province: made in a province if (a) made under an agreement providing continuous possession or use for <= 3 months and supplier delivers or makes it available in the province, or (b) in any other case, (i) for a specified motor vehicle, it is required at the time of supply to be registered under the province's motor-vehicle registration laws, or (ii) otherwise, its ordinary location at the time of supply is in the province." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P2_2, and_assoc]

end rule_ETA_SCH9_P2_2

namespace rule_ETA_SCH9_P2_3

abbrev CaseFacts := Findings (EtaPosCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P2_3.etaPosCond.any (evalEtaPosCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P2_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a) ships to destination in the province specified in carriage contract, or transfers to common carrier/consignee retained by supplier on recipient's behalf for that destination" = true ∧
    x.premise "(b) sends by mail or courier (Sch. IX Part I s. 5 disapplies s. 123(1) 'courier') to an address in the province" = true ∧
    x.candidate "Delivery by shipping, carrier, mail, or courier: for Parts II and VII, property is deemed delivered in a particular province and deemed not delivered in any other province where the supplier (a) ships it to a destination in that province specified in the contract for carriage (FR 'contrat de factage') or transfers possession to a common carrier/consignee retained by the supplier on the recipient's behalf to ship there, or (b) sends it by mail or courier (note: Sch. IX Part I s. 5 disapplies the s. 123(1) Customs Act definition of 'courier') to an address in that province." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P2_3, and_assoc]

end rule_ETA_SCH9_P2_3

namespace rule_ETA_SCH9_P2_4

abbrev CaseFacts := Findings (EtaPosCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P2_4.etaPosCond.any (evalEtaPosCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P2_4 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a) lease/licence of TPP for continuous possession/use <= 3 months" = true ∧
    x.premise "(b) s. 136.1(1)(a) deems more than one supply under the arrangement" = true ∧
    x.premise "(c) absent s. 136.1(1)(a), the supply would be made in the province" = true ∧
    x.candidate "Short-term lease multi-supply continuity: if a TPP lease/licence provides continuous possession/use for <= 3 months, s. 136.1(1)(a) deems multiple supplies under the arrangement, and absent s. 136.1(1)(a) the supply would be made in a province, all those deemed supplies are made in that province. Section 136.1(1)(a) is outside this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P2_4, and_assoc]

end rule_ETA_SCH9_P2_4

namespace rule_ETA_SCH9_P3_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P3_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In Schedule IX Part III, “Canadian rights” in respect of intangible personal property means that part of the property that can be used in Canada." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P3_1, and_assoc]

end rule_ETA_SCH9_P3_1

namespace rule_ETA_SCH9_P3_2

abbrev CaseFacts := Findings (EtaPosCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P3_2.etaPosCond.any (evalEtaPosCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P3_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a)-(c) IPP relating to real property (situated), TPP (ordinarily located), or services (to be performed) -> (i) all or substantially all in Canada is situated/ordinarily located/to be performed in the province, OR (ii) place of negotiation is in the province and not all or substantially all outside the province" = true ∧
    x.premise "(d) other IPP -> (i) all or substantially all Canadian rights usable only in the province, OR (ii) place of negotiation is in the province and usable otherwise than exclusively outside the province" = true ∧
    x.candidate "General place-of-supply rule for intangible personal property: made in a province if (a) relating to real property situated in Canada, (b) relating to TPP ordinarily located in Canada, or (c) relating to services to be performed in Canada: (i) all or substantially all of that real property is situated, TPP is ordinarily located, or services are to be performed in the province, OR (ii) place of negotiation is in the province and it is not the case that all or substantially all are outside the province; or (d) in any other case: (i) all or substantially all of the Canadian rights can be used only in the province, OR (ii) place of negotiation is in the province and the property can be used otherwise than exclusively outside the province." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P3_2, and_assoc]

end rule_ETA_SCH9_P3_2

namespace rule_ETA_SCH9_P3_3

abbrev CaseFacts := Findings (EtaPosCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P3_3.etaPosCond.any (evalEtaPosCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P3_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "subject to Schedule IX Part III s. 2" = true ∧
    x.premise "(a) real property situated in Canada is situated primarily in participating provinces, with the outside-Canada negotiation condition that all or substantially all real property is situated in Canada" = true ∧
    x.premise "(b) TPP ordinarily located in Canada is ordinarily located primarily in participating provinces, with the outside-Canada negotiation condition that all or substantially all TPP is ordinarily located in Canada" = true ∧
    x.premise "(c) services to be performed in Canada are performed primarily in participating provinces, with the outside-Canada negotiation condition that all or substantially all services are to be performed in Canada" = true ∧
    x.premise "(d)(i) Canadian rights cannot be used otherwise than primarily in participating provinces, with the outside-Canada negotiation condition in (d)(ii) that the property cannot be used otherwise than exclusively in Canada" = true ∧
    x.defeats "Sch. IX, Part III(2)" = false ∧
    x.candidate "Participating-province greatest-proportion fallback for intangible personal property: subject to Part III s. 2, for the applicable category: (a) where real property situated in Canada is situated primarily in participating provinces, and, if place of negotiation is outside Canada, all or substantially all real property is situated in Canada; (b) where TPP ordinarily located in Canada is ordinarily located primarily in participating provinces, and, if place of negotiation is outside Canada, all or substantially all TPP is ordinarily located in Canada; (c) where services to be performed in Canada are performed primarily in participating provinces, and, if place of negotiation is outside Canada, all or substantially all services are to be performed in Canada; or (d)(i) where the Canadian rights in respect of the IPP cannot be used otherwise than primarily in participating provinces and, if place of negotiation is outside Canada, (d)(ii) the property cannot be used otherwise than exclusively in Canada — the supply is made in the participating province with the greatest proportion of the real property situated in the participating provinces, TPP ordinarily located in the participating provinces, services to be performed in the participating provinces (bilingual divergence: FR reads 'des services à exécuter au Canada'), or Canadian rights that can be used only in the participating provinces." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P3_3, and_assoc]

end rule_ETA_SCH9_P3_3

namespace rule_ETA_SCH9_P4_1

abbrev CaseFacts := Findings (EtaPosCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P4_1.etaPosCond.any (evalEtaPosCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P4_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "the real property is situated in the province" = true ∧
    x.candidate "Real property in a province: a supply of real property is made in a province if the property is situated in the province." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P4_1, and_assoc]

end rule_ETA_SCH9_P4_1

namespace rule_ETA_SCH9_P4_2

abbrev CaseFacts := Findings (EtaPosCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P4_2.etaPosCond.any (evalEtaPosCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P4_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a) all or substantially all of the real property situated in Canada is in the province, OR" = true ∧
    x.premise "(b) place of negotiation is in the province and not all or substantially all of the real property is outside the province" = true ∧
    x.candidate "Service in relation to real property: made in a province if (a) all or substantially all of the real property situated in Canada is situated in the province, or (b) the place of negotiation is in the province and it is not the case that all or substantially all of the real property is situated outside the province." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P4_2, and_assoc]

end rule_ETA_SCH9_P4_2

namespace rule_ETA_SCH9_P4_3

abbrev CaseFacts := Findings (EtaPosCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P4_3.etaPosCond.any (evalEtaPosCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P4_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "subject to Schedule IX Part IV s. 2" = true ∧
    x.premise "real property situated in Canada is situated primarily in participating provinces" = true ∧
    x.premise "carve-out (EN conjunctive shared meaning; FR bilingual divergence noted): does not apply if place of negotiation is outside Canada AND not all or substantially all of the property is situated in Canada" = true ∧
    x.defeats "Sch. IX, Part IV(2)" = false ∧
    x.candidate "Participating-province greatest-proportion fallback for real-property services: subject to Part IV s. 2, where the Canadian real property is situated primarily in participating provinces, the supply is made in the participating province with the greatest proportion, unless place of negotiation is outside Canada and it is not the case that all or substantially all of the property is in Canada. Bilingual contestable note: EN uses one conjunctive exception ('unless A and B'); FR reads 'sauf si A et sauf si B', which could read as two independent exceptions (unlike parallel Part V s. 3 FR, which is conjunctive); encoded following the narrower shared conjunctive meaning." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P4_3, and_assoc]

end rule_ETA_SCH9_P4_3

namespace rule_ETA_SCH9_P5_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P5_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In Schedule IX Part V, “Canadian element” of a service means the portion of the service that is performed in Canada." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P5_1, and_assoc]

end rule_ETA_SCH9_P5_1

namespace rule_ETA_SCH9_P5_2

abbrev CaseFacts := Findings (EtaPosCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P5_2.etaPosCond.any (evalEtaPosCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P5_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a) all or substantially all of the Canadian element of the service is performed in the province, OR" = true ∧
    x.premise "(b) place of negotiation is in the province and not all or substantially all of the service is performed outside the province" = true ∧
    x.defeats "Sch. IX, Part IV(2)" = false ∧
    x.defeats "Sch. IX, Part IV(3)" = false ∧
    x.defeats "Sch. IX, Part VI(2)" = false ∧
    x.defeats "Sch. IX, Part VI(3)" = false ∧
    x.defeats "Sch. IX, Part VI(4)" = false ∧
    x.defeats "Sch. IX, Part VI(4.1)" = false ∧
    x.defeats "Sch. IX, Part VI(5)" = false ∧
    x.defeats "Sch. IX, Part VII(2)" = false ∧
    x.defeats "Sch. IX, Part VII(3)" = false ∧
    x.defeats "Sch. IX, Part VII(4)" = false ∧
    x.defeats "Sch. IX, Part VIII(2)" = false ∧
    x.defeats "Sch. IX, Part VIII(3)" = false ∧
    x.candidate "General place-of-supply rule for services: subject to Parts IV and VI to VIII, a supply of a service is made in a province if (a) all or substantially all of the Canadian element is performed in the province, or (b) the place of negotiation is in the province and it is not the case that all or substantially all of the service is performed outside the province." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P5_2, and_assoc]

end rule_ETA_SCH9_P5_2

namespace rule_ETA_SCH9_P5_3

abbrev CaseFacts := Findings (EtaPosCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P5_3.etaPosCond.any (evalEtaPosCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P5_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "subject to Schedule IX Part V s. 2" = true ∧
    x.premise "Canadian element of the service is performed primarily in the participating provinces" = true ∧
    x.premise "carve-out: does not apply if place of negotiation is outside Canada and not all or substantially all of the service is performed in Canada" = true ∧
    x.defeats "Sch. IX, Part V(2)" = false ∧
    x.candidate "Participating-province greatest-proportion fallback for services: subject to Part V s. 2, where the Canadian element is performed primarily in the participating provinces, the supply is made in the participating province where the greatest proportion of the Canadian element is performed, unless place of negotiation is outside Canada and not all or substantially all of the service is performed in Canada." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P5_3, and_assoc]

end rule_ETA_SCH9_P5_3

namespace rule_ETA_SCH9_P6_1_CJ

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P6_1_CJ x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In Schedule IX Part VI, “continuous journey” has the meaning assigned by section 1 of Part VII of Schedule VI (outside this block)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P6_1_CJ, and_assoc]

end rule_ETA_SCH9_P6_1_CJ

namespace rule_ETA_SCH9_P6_1_DEST

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P6_1_DEST x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In Schedule IX Part VI, “destination” of a freight transportation service means the place specified by the shipper where possession of the property is transferred to the consignee or addressee." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P6_1_DEST, and_assoc]

end rule_ETA_SCH9_P6_1_DEST

namespace rule_ETA_SCH9_P6_1_FTS

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P6_1_FTS x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In Schedule IX Part VI, “freight transportation service” has the meaning assigned by section 1 of Part VII of Schedule VI (outside this block)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P6_1_FTS, and_assoc]

end rule_ETA_SCH9_P6_1_FTS

namespace rule_ETA_SCH9_P6_1_LEG

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P6_1_LEG x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In Schedule IX Part VI, “leg” of a journey on a conveyance means a part of the journey beginning where passengers embark/disembark or the conveyance stops for servicing/refuelling and ending at the next such stop." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P6_1_LEG, and_assoc]

end rule_ETA_SCH9_P6_1_LEG

namespace rule_ETA_SCH9_P6_1_ORIGIN

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P6_1_ORIGIN x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In Schedule IX Part VI, “origin” of a continuous journey has the meaning assigned by section 1 of Part VII of Schedule VI (outside this block)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P6_1_ORIGIN, and_assoc]

end rule_ETA_SCH9_P6_1_ORIGIN

namespace rule_ETA_SCH9_P6_1_STOPOVER

abbrev CaseFacts := Findings (EtaPosCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P6_1_STOPOVER.etaPosCond.any (evalEtaPosCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P6_1_STOPOVER x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "carve-out: non-air continuous journey of an individual or group with origin and termination in Canada where, at the time the journey begins, scheduled foreign stay is < 24 uninterrupted hours is not a stopover" = true ∧
    x.candidate "In Schedule IX Part VI, “stopover” in a continuous journey has the Schedule VI Part VII s. 1 meaning, except it excludes any place outside Canada on a non-air continuous journey of an individual or group with origin and termination in Canada where, at the time the journey begins, the individual or group is not scheduled to be outside Canada for an uninterrupted period of at least 24 hours. Schedule VI Part VII is outside this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P6_1_STOPOVER, and_assoc]

end rule_ETA_SCH9_P6_1_STOPOVER

namespace rule_ETA_SCH9_P6_1_TERM

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P6_1_TERM x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In Schedule IX Part VI, “termination” of a continuous journey has the meaning assigned by section 1 of Part VII of Schedule VI (outside this block)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P6_1_TERM, and_assoc]

end rule_ETA_SCH9_P6_1_TERM

namespace rule_ETA_SCH9_P6_2

abbrev CaseFacts := Findings (EtaPosCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P6_2.etaPosCond.any (evalEtaPosCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P6_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a) where the ticket/voucher for the first passenger transportation service specifies the origin of the continuous journey: that origin is a place in the province AND the termination and all stopovers are in Canada" = true ∧
    x.premise "(b) in any other case (first ticket/voucher does not specify the origin): the place of negotiation of the supply is in the province" = true ∧
    x.candidate "Passenger transportation service in a continuous journey: made in a province if (a) where the ticket or voucher issued in respect of the first passenger transportation service included in the continuous journey specifies the origin of the continuous journey, the origin is a place in the province and the termination and all stopovers are in Canada; and (b) in any other case (where that first ticket or voucher does not specify the origin), the place of negotiation of the supply is in the province." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P6_2, and_assoc]

end rule_ETA_SCH9_P6_2

namespace rule_ETA_SCH9_P6_3

abbrev CaseFacts := Findings (EtaPosCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P6_3.etaPosCond.any (evalEtaPosCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P6_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "sale of TPP or supply of a non-passenger service to an individual on board a conveyance in a passenger transportation business" = true ∧
    x.premise "physical possession transferred or service wholly performed on board during a leg that begins in any participating province and ends in any participating province" = true ∧
    x.candidate "On-board sales of TPP or non-passenger services: where supplied to an individual on board a conveyance in the course of a passenger transportation business and physical possession is transferred or the service is wholly performed on board during a leg beginning in a participating province and ending in a participating province, the supply is made in the participating province where that leg begins." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P6_3, and_assoc]

end rule_ETA_SCH9_P6_3

namespace rule_ETA_SCH9_P6_4

abbrev CaseFacts := Findings (EtaPosCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P6_4.etaPosCond.any (evalEtaPosCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P6_4 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "supplied by the same person in connection with a passenger transportation service: (a) baggage transport or (b) supervising an unaccompanied child" = true ∧
    x.candidate "Ancillary passenger services: baggage transportation or unaccompanied-child supervision supplied by a person in connection with their passenger transportation service is made in the same province as the passenger transportation service." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P6_4, and_assoc]

end rule_ETA_SCH9_P6_4

namespace rule_ETA_SCH9_P6_4_1

abbrev CaseFacts := Findings (EtaPosCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P6_4_1.etaPosCond.any (evalEtaPosCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P6_4_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "service of issuing, delivering, amending, replacing, or cancelling a ticket, voucher, or reservation supplied by a person for a supply by that same person of a passenger transportation service" = true ∧
    x.candidate "Ticketing and reservation services: a supply by a person of a service of issuing, delivering, amending, replacing, or cancelling a ticket, voucher, or reservation for a supply by that same person of a passenger transportation service is made in the province where that passenger transportation service would be made if completed under the agreement." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P6_4_1, and_assoc]

end rule_ETA_SCH9_P6_4_1

namespace rule_ETA_SCH9_P6_5

abbrev CaseFacts := Findings (EtaPosCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P6_5.etaPosCond.any (evalEtaPosCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P6_5 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "destination of the freight transportation service is in the province" = true ∧
    x.defeats "Sch. IX, Part VII(2)" = false ∧
    x.defeats "Sch. IX, Part VII(3)" = false ∧
    x.defeats "Sch. IX, Part VII(4)" = false ∧
    x.candidate "Freight transportation services: subject to Part VII (postage), a supply of a freight transportation service is made in a province if the destination of the service is in the province." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P6_5, and_assoc]

end rule_ETA_SCH9_P6_5

namespace rule_ETA_SCH9_P7_1_STAMP

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P7_1_STAMP x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In Schedule IX Part VII, “postage stamp” means a stamp authorized by Canada Post Corporation as evidence of postage payment, excluding a postage meter impression, a permit imprint, or any 'business reply' indicia or item bearing that indicia." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P7_1_STAMP, and_assoc]

end rule_ETA_SCH9_P7_1_STAMP

namespace rule_ETA_SCH9_P7_1_IMPRINT

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P7_1_IMPRINT x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In Schedule IX Part VII, “permit imprint” means indicia authorized exclusively for a person under a Canada Post Corporation agreement as evidence of postage payment, excluding a postage meter impression or any 'business reply' indicia or item bearing that indicia." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P7_1_IMPRINT, and_assoc]

end rule_ETA_SCH9_P7_1_IMPRINT

namespace rule_ETA_SCH9_P7_2A

abbrev CaseFacts := Findings (EtaPosCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P7_2A.etaPosCond.any (evalEtaPosCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P7_2A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "postage stamp or postage-paid card, package, or similar item (other than one bearing a 'business reply' indicia) authorized by Canada Post Corporation" = true ∧
    x.premise "supplier delivers the stamp or item in the province to the recipient" = true ∧
    x.candidate "Supply of postage stamps and postage-paid items: a supply of a postage stamp or postage-paid card, package, or similar item (other than an item bearing a 'business reply' indicia) authorized by Canada Post Corporation is made in a province if the supplier delivers the stamp or item in the province to the recipient." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P7_2A, and_assoc]

end rule_ETA_SCH9_P7_2A

namespace rule_ETA_SCH9_P7_2B

abbrev CaseFacts := Findings (EtaPosCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P7_2B.etaPosCond.any (evalEtaPosCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P7_2B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "stamp or postage-paid item delivered in the province is used as evidence of payment of postage for a mail delivery service" = true ∧
    x.premise "exception (service only): does not apply if (a) made pursuant to a bill of lading, OR (b) consideration for the mail delivery service >= $5 and destination address is not in a participating province" = true ∧
    x.candidate "Mail delivery service evidenced by a postage stamp or postage-paid item: where such a stamp or item delivered in a province is used as evidence of payment of postage for a mail delivery service, the supply of the mail delivery service is made in that province, UNLESS (a) made pursuant to a bill of lading, or (b) consideration for the service is $5 or more and the address to which the mail is sent is not in a participating province." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P7_2B, and_assoc]

end rule_ETA_SCH9_P7_2B

namespace rule_ETA_SCH9_P7_3

abbrev CaseFacts := Findings (EtaPosCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P7_3.etaPosCond.any (evalEtaPosCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P7_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "not made pursuant to a bill of lading" = true ∧
    x.candidate "Postage meter impressions: a Canada Post mail delivery service evidenced by a postage meter impression is made in the province where the meter is ordinarily located when the recipient pays Canada Post for that postage, unless made pursuant to a bill of lading." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P7_3, and_assoc]

end rule_ETA_SCH9_P7_3

namespace rule_ETA_SCH9_P7_4

abbrev CaseFacts := Findings (EtaPosCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P7_4.etaPosCond.any (evalEtaPosCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P7_4 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "otherwise than pursuant to a bill of lading" = true ∧
    x.candidate "Permit imprints: a Canada Post mail delivery service (not under a bill of lading) evidenced by a permit imprint is made in the province where the recipient deposits the mail with Canada Post under the permit-imprint agreement." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P7_4, and_assoc]

end rule_ETA_SCH9_P7_4

namespace rule_ETA_SCH9_P8_1

abbrev CaseFacts := Findings (EtaPosCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P8_1.etaPosCond.any (evalEtaPosCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P8_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a) where the consideration paid or payable for the service is charged or applied to an account that the recipient has with a person carrying on the business of supplying telecommunication services and the account relates to telecommunications facilities used or available for use by the recipient to obtain telecommunication services: all those telecommunications facilities are ordinarily located in the province" = true ∧
    x.premise "(b) in any other case (consideration is not so charged or applied to such an account): the telecommunications facility used to initiate the service is located in the province" = true ∧
    x.candidate "In Schedule IX Part VIII, “billing location” for a telecommunication service supplied to a recipient is in a province if (a) where the consideration paid or payable for the service is charged or applied to an account that the recipient has with a person who carries on the business of supplying telecommunication services and the account relates to telecommunications facilities that are used or are available for use by the recipient to obtain telecommunication services, all those telecommunications facilities are ordinarily located in the province; and (b) in any other case (where the consideration is not so charged or applied to such an account), the telecommunications facility used to initiate the service is located in the province." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P8_1, and_assoc]

end rule_ETA_SCH9_P8_1

namespace rule_ETA_SCH9_P8_2

abbrev CaseFacts := Findings (EtaPosCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P8_2.etaPosCond.any (evalEtaPosCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P8_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "other than a telecommunication service referred to in Part VIII s. 3" = true ∧
    x.premise "(a) making facilities available: (i) all ordinarily located in the province, OR (ii) invoice sent to an address in the province" = true ∧
    x.premise "(b) other telecom service: (i) emitted and received in the province, (ii) emitted or received in the province AND billing location in the province, OR (iii) emitted in the province, received outside, and billing location not in a province where emitted or received" = true ∧
    x.defeats "Sch. IX, Part VIII(3)" = false ∧
    x.candidate "General place-of-supply rule for telecommunication services (other than a s. 3 sole-access channel): (a) making facilities available -> in the province where all facilities are ordinarily located, or else where the invoice is sent; (b) any other telecom service -> in the province if (i) emitted AND received in the province, (ii) emitted OR received in the province AND billing location is in the province, or (iii) emitted in the province, received outside, and billing location is not in a province in which the telecommunication is emitted or received." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P8_2, and_assoc]

end rule_ETA_SCH9_P8_2

namespace rule_ETA_SCH9_P8_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P8_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Sole-access telecommunications channel: granting sole access to a telecommunications channel (within s. 136.4) is made in a province if deemed under s. 136.4 to be made in that province. Section 136.4 is outside this block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P8_3, and_assoc]

end rule_ETA_SCH9_P8_3

namespace rule_ETA_SCH9_P9_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P9_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Deemed property supplies under listed Part IX sections: notwithstanding any other Part of Schedule IX, a supply of property deemed made or received at any time under ss. 129, 129.1, 171, 171.1, 172, 183(1)/(4), 184(1)/(3), 196.1, or 268 is made where the property is situated at that time. Those listed deeming sections are outside this block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P9_1, and_assoc]

end rule_ETA_SCH9_P9_1

namespace rule_ETA_SCH9_P9_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P9_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Supplies deemed in a province under Part IX or regulations: notwithstanding any other Part of Schedule IX, a supply of property or a service is made in a province if deemed under Part IX or regulations made under Part IX to be made in the province. Regulations are outside this block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P9_2, and_assoc]

end rule_ETA_SCH9_P9_2

namespace rule_ETA_SCH9_P9_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P9_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Prescribed supplies in a province: notwithstanding any other Part of Schedule IX, a supply of property or a service is made in a province if prescribed to be made in the province. Prescribed rules in the Regulations are outside this block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_SCH9_P9_3, and_assoc]

end rule_ETA_SCH9_P9_3

namespace rule_ETA_165_1

abbrev CaseFacts := Findings (EtaPosCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_165_1.etaPosCond.any (evalEtaPosCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_165_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "every recipient of a taxable supply made in Canada" = true ∧
    x.premise "taxable supply made in Canada (determined under ss. 142–143)" = true ∧
    x.defeats "Part IX" = false ∧
    x.performed "Federal GST imposition: subject to Part IX, every recipient of a taxable supply made in Canada shall pay to Her Majesty in right of Canada tax calculated at 5% on the value of the consideration for the supply (typed formula variable `consideration` represents the value of the consideration)." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_165_1, and_assoc]

end rule_ETA_165_1

namespace rule_ETA_165_2

abbrev CaseFacts := Findings (EtaPosCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_165_2.etaPosCond.any (evalEtaPosCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_165_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "every recipient of a taxable supply made in a participating province" = true ∧
    x.premise "taxable supply made in a participating province (determined under s. 144.1 and Schedule IX)" = true ∧
    x.defeats "Part IX" = false ∧
    x.performed "Provincial HST component: subject to Part IX, every recipient of a taxable supply made in a participating province shall pay to Her Majesty in right of Canada, in addition to the 5% tax under s. 165(1), tax calculated at the tax rate for that province on the value of the consideration for the supply." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_165_2, and_assoc]

end rule_ETA_165_2

namespace rule_ETA_165_3

abbrev CaseFacts := Findings (EtaPosCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_165_3.etaPosCond.any (evalEtaPosCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_165_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "taxable supply is a zero-rated supply (included in Schedule VI)" = true ∧
    x.defeats "165(1)" = false ∧
    x.defeats "165(2)" = false ∧
    x.candidate "Zero-rated supply rate: the tax rate in respect of a taxable supply that is a zero-rated supply (Schedule VI, outside this block) is 0%. Note: FR 'Le taux de la taxe relative à une fourniture détaxée est nul' confirms this is not the s. 123(1) participating-province 'tax rate' ('taux de taxe')." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_165_3, and_assoc]

end rule_ETA_165_3

namespace rule_ETA_165_4

abbrev CaseFacts := Findings (EtaPosCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_165_4.etaPosCond.any (evalEtaPosCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_165_4 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "supply of property or a service made in the Nova Scotia offshore area or the Newfoundland offshore area" = true ∧
    x.premise "s. 165(2) does apply where the supplier makes the supply in the course of an offshore activity, or the recipient acquires the property or service for consumption, use, or supply in the course of an offshore activity" = true ∧
    x.defeats "165(2)" = false ∧
    x.candidate "Offshore-area non-application of provincial HST: s. 165(2) does not apply to a supply of property or a service made in the Nova Scotia offshore area or the Newfoundland offshore area unless the supplier makes the supply in the course of an offshore activity or the recipient acquires the property or service for consumption, use, or supply in the course of an offshore activity." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_165_4, and_assoc]

end rule_ETA_165_4

namespace rule_ETA_165_1_1A

abbrev CaseFacts := Findings (EtaPosCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_165_1_1A.etaPosCond.any (evalEtaPosCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_165_1_1A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "consideration for a supply of a telecommunication service is paid by depositing coins in a coin-operated telephone" = true ∧
    x.premise "amount deposited for the supply <= $0.25" = true ∧
    x.defeats "165(1)" = false ∧
    x.defeats "165(2)" = false ∧
    x.candidate "Pay telephones (deposit <= $0.25): where consideration for a telecommunication service is paid by depositing coins in a coin-operated telephone and the amount deposited does not exceed $0.25, the tax payable is $0." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_165_1_1A, and_assoc]

end rule_ETA_165_1_1A

namespace rule_ETA_165_1_1B

abbrev CaseFacts := Findings (EtaPosCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_165_1_1B.etaPosCond.any (evalEtaPosCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_165_1_1B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "consideration for a supply of a telecommunication service is paid by depositing coins in a coin-operated telephone" = true ∧
    x.premise "amount deposited > $0.25" = true ∧
    x.premise "rounding: fractional remainder of a $0.05 multiple < $0.025 EN 'may be disregarded' / FR 'il n'est pas tenu compte' (bilingual divergence noted); >= $0.025 deemed $0.05" = true ∧
    x.defeats "165(1)" = false ∧
    x.defeats "165(2)" = false ∧
    x.candidate "Pay telephones (deposit > $0.25): where coins deposited in a coin-operated telephone exceed $0.25, tax payable is the total of ss. 165(1) and (2) amounts, rounded to the nearest $0.05 (fractions < $0.025: EN 'may be disregarded' [permissive] vs FR 'il n'est pas tenu compte' [mandatory] — recorded bilingual contestable point; fractions >= $0.025 deemed $0.05 in both versions). The typed formula computes the unrounded combined tax; nearest-$0.05 rounding has no Expr operator and is recorded in conditions and amounts." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_165_1_1B, and_assoc]

end rule_ETA_165_1_1B

namespace rule_ETA_165_1_2

abbrev CaseFacts := Findings (EtaPosCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_165_1_2.etaPosCond.any (evalEtaPosCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_165_1_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "consideration for TPP or a service paid by depositing a single coin in a mechanical coin-operated device" = true ∧
    x.premise "device is designed to accept only a single coin of $0.25 or less as total consideration" = true ∧
    x.premise "TPP is dispensed from or service is rendered through operation of the device" = true ∧
    x.defeats "165(1)" = false ∧
    x.defeats "165(2)" = false ∧
    x.candidate "Mechanical single-coin devices (<= $0.25): where consideration for TPP or a service is paid by depositing a single coin in a mechanical coin-operated device designed to accept only a single coin of $0.25 or less and the TPP is dispensed or service rendered through operating the device, tax payable is $0." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_165_1_2, and_assoc]

end rule_ETA_165_1_2

namespace rule_ETA_165_1_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_165_1_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Right to use a single-coin mechanical device: for s. 165.1(2), a supply of a right to use such a device is deemed to be a supply of a service rendered through the operation of the device." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_165_1_3, and_assoc]

end rule_ETA_165_1_3

namespace rule_ETA_165_2_1

abbrev CaseFacts := Findings (EtaPosCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_165_2_1.etaPosCond.any (evalEtaPosCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_165_2_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a supplier or recipient" = true ∧
    x.premise "two or more taxable supplies are included in an invoice, receipt, or agreement" = true ∧
    x.premise "tax under s. 165 is imposed on each supply at the same rate or rates" = true ∧
    x.premise "base is limited to the consideration for those supplies that is included in the invoice, receipt, or agreement" = true ∧
    x.invoked "Calculation of tax on several supplies: where two or more taxable supplies are included in one invoice, receipt, or agreement and taxed under s. 165 at the same rate or rates, tax calculated on the consideration for those supplies that is included in the invoice, receipt, or agreement may be calculated on the total of that consideration (`totalRate` is the common rate or sum of rates under s. 165; `totalConsideration` is the total included consideration)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_165_2_1, and_assoc]

end rule_ETA_165_2_1

namespace rule_ETA_165_2_2

abbrev CaseFacts := Findings (EtaPosCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_165_2_2.etaPosCond.any (evalEtaPosCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_165_2_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "tax payable under Division II on one or more supplies in an invoice, receipt, or agreement includes a fraction of a cent" = true ∧
    x.premise "(a) fraction < half a cent ($0.005) -> EN 'may be disregarded' / FR 'il n'est pas tenu compte' (bilingual divergence noted)" = true ∧
    x.premise "(b) fraction >= half a cent ($0.005) -> deemed equal to one cent ($0.01)" = true ∧
    x.candidate "Half-cent rounding of Division II tax: where tax payable under Division II on one or more supplies in an invoice, receipt, or agreement includes a fraction of a cent, (a) a fraction < $0.005 (EN 'may be disregarded' [permissive] vs FR 'il n'est pas tenu compte' [mandatory] — recorded bilingual contestable point), and (b) a fraction >= $0.005 is deemed to be $0.01 (one cent) in both versions. Carried in prose because Expr has no nearest-cent rounding operator." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_165_2_2, and_assoc]

end rule_ETA_165_2_2

namespace rule_ETA_166

abbrev CaseFacts := Findings (EtaPosCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_166.etaPosCond.any (evalEtaPosCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_166 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a recipient of a taxable supply made by a non-registrant small supplier" = true ∧
    x.premise "consideration or part becomes due, or is paid before becoming due, at a time when the person is a small supplier who is not a registrant (EN; FR timing nuance noted)" = true ∧
    x.premise "carve-outs (exclusion does NOT apply): (a) sale of real property, (b) sale of capital personal property by a municipality, or (c) sale of capital designated municipal property by a s. 259 designated municipality" = true ∧
    x.defeats "165(1)" = false ∧
    x.defeats "165(2)" = false ∧
    x.candidate "Small-supplier non-registrant exclusion: consideration (or part) becoming due or paid early at a time when the person is a small supplier who is not a registrant is excluded from calculating tax payable, EXCEPT for (a) a sale of real property, (b) a sale of capital personal property by a municipality, or (c) a sale of capital designated municipal property by a person designated as a municipality for s. 259 (s. 259 is outside this block). Bilingual note: EN tests both small-supplier and non-registrant status at due/payment time; FR attaches small-supplier status to making the supply and non-registration to due/payment time." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_166, and_assoc]

end rule_ETA_166

namespace rule_ETA_167_1A

abbrev CaseFacts := Findings (EtaPosCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_167_1A.etaPosCond.any (evalEtaPosCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_167_1A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "supplier makes a supply of a business or part of a business established or carried on by the supplier (or acquired from another who established/carried it on)" = true ∧
    x.premise "under the agreement, recipient acquires ownership, possession, or use of all or substantially all property reasonably necessary to carry on the business or part as a business" = true ∧
    x.candidate "For the purposes of Part IX, supply of business assets — separate-supply deeming: where a supplier supplies a business or part of a business and the recipient acquires ownership, possession, or use of all or substantially all property reasonably necessary to carry it on as a business, the supplier is deemed to make a separate supply of each property and service for the part of consideration reasonably attributable to it (FR 'imputable', without reasonableness qualifier)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_167_1A, and_assoc]

end rule_ETA_167_1A

namespace rule_ETA_167_1B

abbrev CaseFacts := Findings (EtaPosCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_167_1B.etaPosCond.any (evalEtaPosCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_167_1B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the supplier and the recipient" = true ∧
    x.premise "qualifying s. 167(1) supply of a business or part" = true ∧
    x.premise "carve-out: not available where supplier is a registrant and recipient is not a registrant" = true ∧
    x.premise "joint election in prescribed form containing prescribed information" = true ∧
    x.invoked "Joint election for business-asset supply: under a qualifying s. 167(1) supply of a business or part, the supplier and recipient may jointly elect in prescribed form containing prescribed information to have s. 167(1.1) apply, EXCEPT where the supplier is a registrant and the recipient is not a registrant." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_167_1B, and_assoc]

end rule_ETA_167_1B

namespace rule_ETA_167_1_1

abbrev CaseFacts := Findings (EtaPosCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_167_1_1.etaPosCond.any (evalEtaPosCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_167_1_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the recipient of a business-asset supply under a s. 167(1) joint election" = true ∧
    x.premise "joint election made under s. 167(1) (see ETA-167-1B)" = true ∧
    x.premise "if recipient is a registrant, recipient files election with Minister by Division V return due date for first reporting period in which tax would otherwise become payable (or later day Minister may determine on application of the recipient)" = true ∧
    x.premise "carve-outs where tax remains payable: (a)(i) taxable service to be rendered by supplier, (a)(ii) taxable lease/licence/similar arrangement, (a)(iii) taxable sale of real property if recipient is not a registrant" = true ∧
    x.premise "(b) capital-property preconditions: property was capital property of supplier AND is being acquired by recipient for use as capital property of recipient" = true ∧
    x.premise "(b)(i) commercial-use deeming applies where, but for s. 167(1.1), tax would have been payable by recipient; (b)(ii) non-commercial-use deeming applies where, notwithstanding s. 167(1.1), tax would not have been payable" = true ∧
    x.defeats "165(1)" = false ∧
    x.defeats "165(2)" = false ∧
    x.candidate "Effect of s. 167(1) joint election: where a supplier and recipient make a joint election under s. 167(1) and the recipient, if a registrant, files the election with the Minister by the Division V return due date for the recipient's first reporting period in which tax would otherwise become payable (or a later day the Minister may determine on application of the recipient): (a) no tax is payable on supplies under the agreement EXCEPT (i) a taxable service to be rendered by the supplier, (ii) a taxable lease/licence/similar arrangement of property, and (iii) if recipient is not a registrant, a taxable sale of real property; and (b) for the purposes of Part IX, for property that was capital property of the supplier being acquired for use as capital property of the recipient, the recipient is deemed to acquire it for use exclusively in commercial activities (if but for s. 167(1.1) tax would have been payable) or exclusively in non-commercial activities (if notwithstanding s. 167(1.1) tax would not have been payable)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_167_1_1, and_assoc]

end rule_ETA_167_1_1

namespace rule_ETA_167_2

abbrev CaseFacts := Findings (EtaPosCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_167_2.etaPosCond.any (evalEtaPosCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_167_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a registrant beneficiary receiving business assets from a deceased individual's estate" = true ∧
    x.premise "(a) immediately before death, deceased individual held property for consumption, use, or supply in a business carried on by the individual immediately before death" = true ∧
    x.premise "(b) estate supplies property under will or succession law to an individual beneficiary who is a registrant" = true ∧
    x.premise "(c) property is received for consumption, use, or supply in commercial activities of the beneficiary" = true ∧
    x.premise "(d) estate and beneficiary jointly elect under s. 167(2)" = true ∧
    x.defeats "165(1)" = false ∧
    x.defeats "165(2)" = false ∧
    x.candidate "Supply of business assets of a deceased individual: where (a) immediately before death an individual held property for a business carried on by the individual immediately before death (FR 'une entreprise qu'il exploitait alors' fixes the narrower shared meaning), (b) estate supplies it under will or succession laws to an individual beneficiary who is a registrant, (c) beneficiary receives it for commercial activities, and (d) estate and beneficiary jointly elect, no tax is payable and beneficiary is deemed to acquire the property exclusively for commercial activities." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_167_2, and_assoc]

end rule_ETA_167_2

namespace rule_ETA_167_1

abbrev CaseFacts := Findings (EtaPosCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_167_1.etaPosCond.any (evalEtaPosCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_167_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the recipient of a business supply including goodwill" = true ∧
    x.premise "supply of a business or part of a business established or carried on by supplier (or acquired from another who established/carried it on)" = true ∧
    x.premise "recipient acquires ownership, possession, or use of all or substantially all property reasonably necessary to carry on the business or part as a business" = true ∧
    x.premise "part of consideration is reasonably attributable to goodwill of the business or part" = true ∧
    x.defeats "165(1)" = false ∧
    x.defeats "165(2)" = false ∧
    x.candidate "Goodwill exclusion: for Part IX, where a supplier supplies a business or part of a business, the recipient acquires ownership, possession, or use of all or substantially all property reasonably necessary to carry it on as a business, and part of the consideration can reasonably be attributed to goodwill (FR 'est imputable'), that goodwill consideration is excluded from calculating tax payable." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_167_1, and_assoc]

end rule_ETA_167_1

namespace rule_ETA_167_11_1_AFB

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_167_11_1_AFB x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In s. 167.11, “authorized foreign bank” has the meaning assigned by section 2 of the Bank Act (outside this block)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_167_11_1_AFB, and_assoc]

end rule_ETA_167_11_1_AFB

namespace rule_ETA_167_11_1_FBB

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_167_11_1_FBB x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In s. 167.11, “foreign bank branch” means a branch as defined in paragraph (b) of the definition 'branch' in section 2 of the Bank Act (outside this block)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_167_11_1_FBB, and_assoc]

end rule_ETA_167_11_1_FBB

namespace rule_ETA_167_11_1_QS

abbrev CaseFacts := Findings (EtaPosCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_167_11_1_QS.etaPosCond.any (evalEtaPosCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_167_11_1_QS x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "supply of property or service made in Canada under an agreement (excluding registrant supplier to non-registrant recipient at agreement time)" = true ∧
    x.premise "(a) made by a corporation resident in Canada related to the recipient" = true ∧
    x.premise "(b) made after June 27, 1999 and before the day that is one year after (i) the day of a Bank Act s. 534(1) order in respect of the recipient, if made after the royal assent day and before the day one year after it, or (ii) otherwise, the royal assent day" = true ∧
    x.premise "(c) recipient is non-resident, is or applied under Bank Act s. 524(1) to become an authorized foreign bank, and acquired the property or service for consumption, use, or supply by the recipient for the purpose of establishing and commencing business in Canada as an authorized foreign bank at a foreign bank branch of the authorized foreign bank" = true ∧
    x.candidate "In s. 167.11, “qualifying supply” means a supply in Canada under an agreement (other than registrant supplier to non-registrant recipient at agreement time) (a) made by a corporation resident in Canada related to the recipient, (b) made after June 27, 1999 and before the day that is one year after (i) the day of a Bank Act s. 534(1) Superintendent order in respect of the recipient (if made after the royal assent day and before the day one year after it) or (ii) otherwise, the royal assent day, and (c) received by a non-resident that is (or applied under Bank Act s. 524(1) to become) an authorized foreign bank and that acquired the property or service for consumption, use, or supply by the recipient for the purpose of the establishment and commencement of business in Canada by the recipient as an authorized foreign bank at a foreign bank branch of the authorized foreign bank. Bank Act provisions, 'resident in Canada' (s. 132), and 'related' (s. 126) are outside this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_167_11_1_QS, and_assoc]

end rule_ETA_167_11_1_QS

namespace rule_ETA_167_11_2

abbrev CaseFacts := Findings (EtaPosCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_167_11_2.etaPosCond.any (evalEtaPosCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_167_11_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "supplier and recipient of a qualifying supply make a joint election in accordance with s. 167.11(7)" = true ∧
    x.premise "(b) goodwill deeming does not operate where s. 167.1 applies to the qualifying supply" = true ∧
    x.defeats "167.1" = false ∧
    x.candidate "For the purposes of Part IX, foreign bank branch asset transfer election — separate supplies and goodwill deeming: if supplier and recipient of a qualifying supply make a valid joint election under s. 167.11(7), (a) supplier is deemed to make and recipient to receive a separate supply of each property and service supplied under the agreement for reasonably attributable consideration, (b) goodwill consideration is deemed attributed to a taxable supply of IPP unless s. 167.1 applies to the qualifying supply, and (c) ss. 167.11(3)–(6) apply to the supply of each property and service that is supplied under the agreement for the qualifying supply." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_167_11_2, and_assoc]

end rule_ETA_167_11_2

namespace rule_ETA_167_11_3A

abbrev CaseFacts := Findings (EtaPosCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_167_11_3A.etaPosCond.any (evalEtaPosCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_167_11_3A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the recipient of a qualifying supply under a s. 167.11(2) election" = true ∧
    x.premise "joint election made under s. 167.11(2) in respect of a qualifying supply" = true ∧
    x.premise "carve-outs where tax remains payable: (a)(i) service to be rendered by supplier, (a)(ii) service unless s. 167(1)(a) applies, (a)(iii) lease/licence, (a)(iv) non-registrant real property sale, (a)(v) repeat s. 167.11(3) relief, (a)(vi) non-capital IPP where A − B > 10 percentage points (A = supplier commercial-use percentage immediately before; B = recipient commercial-use percentage immediately after; fractions of 1 > 10/100)" = true ∧
    x.defeats "165(1)" = false ∧
    x.defeats "165(2)" = false ∧
    x.candidate "For the purposes of Part IX, effect of s. 167.11(2) election — tax relief (para. (a)): no tax is payable on supplies under the agreement EXCEPT (i) taxable service to be rendered by supplier, (ii) taxable service unless s. 167(1)(a) applies, (iii) taxable lease/licence/similar arrangement, (iv) taxable sale of real property if recipient is not a registrant, (v) property/service previously relieved under s. 167.11(3), and (vi) non-capital IPP where A − B exceeds 10 percentage points, where A = extent (as a percentage of the supplier's total use) of the supplier's use of the property in commercial activities immediately before the qualifying supply and B = the recipient's corresponding extent immediately after (typed formula carries A − B only with fraction-of-1 inputs `pctSupplier`, `pctRecipient`; the strict `> 10%` comparison is in prose)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_167_11_3A, and_assoc]

end rule_ETA_167_11_3A

namespace rule_ETA_167_11_3B

abbrev CaseFacts := Findings (EtaPosCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_167_11_3B.etaPosCond.any (evalEtaPosCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_167_11_3B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "joint election under s. 167.11(2) in respect of a qualifying supply" = true ∧
    x.premise "in the absence of s. 167.11(3), tax would have been payable by the recipient in respect of the supply" = true ∧
    x.premise "property was capital property of the supplier AND is being acquired by the recipient for use as capital property of the recipient" = true ∧
    x.candidate "For the purposes of Part IX, s. 167.11(3)(b) commercial capital-property deeming: under a s. 167.11(2) joint election, if absent s. 167.11(3) tax would have been payable by the recipient on a supply of property under the agreement, the property was capital property of the supplier, and it is being acquired by the recipient for use as capital property of the recipient, the recipient is deemed to have so acquired it for use exclusively in the course of commercial activities of the recipient." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_167_11_3B, and_assoc]

end rule_ETA_167_11_3B

namespace rule_ETA_167_11_3C

abbrev CaseFacts := Findings (EtaPosCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_167_11_3C.etaPosCond.any (evalEtaPosCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_167_11_3C x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "joint election under s. 167.11(2) in respect of a qualifying supply" = true ∧
    x.premise "despite s. 167.11(3), tax would not have been payable by the recipient in respect of the supply" = true ∧
    x.premise "property was capital property of the supplier AND is being acquired by the recipient for use as capital property of the recipient" = true ∧
    x.candidate "For the purposes of Part IX, s. 167.11(3)(c) non-commercial capital-property deeming: under a s. 167.11(2) joint election, if despite s. 167.11(3) tax would not have been payable by the recipient on a supply of property under the agreement, the property was capital property of the supplier, and it is being acquired by the recipient for use as capital property of the recipient, the recipient is deemed to have so acquired it for use exclusively in activities of the recipient that are not commercial activities." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_167_11_3C, and_assoc]

end rule_ETA_167_11_3C

namespace rule_ETA_167_11_3D

abbrev CaseFacts := Findings (EtaPosCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_167_11_3D.etaPosCond.any (evalEtaPosCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_167_11_3D x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "joint election under s. 167.11(2) in respect of a qualifying supply" = true ∧
    x.premise "property of the supplier was used by the supplier immediately before that time otherwise than as capital property of the supplier" = true ∧
    x.premise "in the absence of s. 167.11(3)(d), tax would have been payable by the recipient in respect of the supply" = true ∧
    x.candidate "For the purposes of Part IX, s. 167.11(3)(d) non-capital property deeming: under a s. 167.11(2) joint election, if the recipient acquires under the agreement property of the supplier that was used by the supplier immediately before that time otherwise than as capital property of the supplier and, absent para. (d), tax would have been payable by the recipient, the recipient is deemed to have acquired the property for consumption, use, or supply in the course of commercial activities and otherwise than as capital property of the recipient." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_167_11_3D, and_assoc]

end rule_ETA_167_11_3D

namespace rule_ETA_167_11_4

abbrev CaseFacts := Findings (EtaPosCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_167_11_4.etaPosCond.any (evalEtaPosCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_167_11_4 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "joint election under s. 167.11(2), property was capital property of supplier immediately before qualifying supply, and no tax payable by reason of s. 167.11(3)" = true ∧
    x.premise "(a) applies if the last acquisition of the property by the recipient is the acquisition at the time the qualifying supply is made" = true ∧
    x.premise "(b) applies if the last supply to the recipient of the property is the supply at the time the qualifying supply is made" = true ∧
    x.premise "(c) applies at any particular time on or after the last acquisition or importation by the supplier and before the qualifying supply" = true ∧
    x.candidate "For the purposes of Part IX, basic tax content continuity under s. 167.11(3): where capital property of the supplier passes tax-free under s. 167.11(3), references in paras. (a) and (b) of s. 123(1) 'basic tax content' are read as references to the supplier for (a) last acquisition/importation (where recipient's last acquisition was the qualifying supply), (b) last supply (where the last supply to the recipient of the property was the qualifying supply), and (c) at any particular time on or after the supplier's last acquisition/importation and before the qualifying supply, where the property or an improvement to it is acquired, imported, or brought into a participating province, including tax payable/exempt, SLFI s. 225.2(2) provincial percentages, and prior rebates, refunds, remissions, or other recoveries. The s. 123(1) 'basic tax content' and 'selected listed financial institution' definitions and s. 225.2(2) are outside this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_167_11_4, and_assoc]

end rule_ETA_167_11_4

namespace rule_ETA_167_11_5

abbrev CaseFacts := Findings (EtaPosCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_167_11_5.etaPosCond.any (evalEtaPosCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_167_11_5 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the recipient of a pre-November 17, 2005 elected qualifying supply" = true ∧
    x.premise "joint election under s. 167.11(2) for a qualifying supply made before November 17, 2005" = true ∧
    x.premise "tax was paid by the recipient despite no tax being payable under s. 167.11(3)" = true ∧
    x.premise "deduction taken in determining net tax for the reporting period in which the election is filed with the Minister (sum of per-supply A − B amounts)" = true ∧
    x.defeats "167.11(4)" = false ∧
    x.invoked "For the purposes of Part IX, net-tax adjustment for pre-November 17, 2005 elected qualifying supplies: where tax was paid despite s. 167.11(3) relief, that tax is deemed (except for s. 167.11(4) and despite s. 167.11(3)) to have been payable, and the recipient may deduct, in determining net tax for the reporting period in which the election is filed with the Minister, the total of all per-supply amounts determined by A − B, where A is the tax paid by the recipient despite s. 167.11(3) and B is the total of (a) input tax credits the recipient was entitled to claim, (b) other net-tax deductions (other than under s. 167.11(5)), and (c) rebates, refunds, remissions, or other recoveries (other than (a) and (b)). Note: no floor words appear in EN or FR; the typed formula carries one per-supply A − B term, and a negative term offsets positive terms in the total. 'Net tax' and 'input tax credit' live in eta-input-tax-credits (outside this block)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_167_11_5, and_assoc]

end rule_ETA_167_11_5

namespace rule_ETA_167_11_6

abbrev CaseFacts := Findings (EtaPosCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_167_11_6.etaPosCond.any (evalEtaPosCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_167_11_6 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "joint election made under s. 167.11(2) in respect of a qualifying supply" = true ∧
    x.premise "assessment/reassessment is solely to account for tax, net tax, or other amounts payable by recipient or remittable by supplier for the supply" = true ∧
    x.premise "made within 4 years after the later of election filing day and qualifying supply day" = true ∧
    x.defeats "section 298" = false ∧
    x.invoked "Assessment limitation period for s. 167.11(2) elections: s. 298 applies, and the Minister has until 4 years after the later of the day on which the election under s. 167.11(2) is filed with the Minister and the day on which the qualifying supply is made to assess, reassess, or make an additional assessment solely to take into account amounts arising from the elected supply. Section 298 is outside this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_167_11_6, and_assoc]

end rule_ETA_167_11_6

namespace rule_ETA_167_11_7

abbrev CaseFacts := Findings (EtaPosCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_167_11_7.etaPosCond.any (evalEtaPosCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_167_11_7 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a) recipient files in prescribed form containing prescribed information by the latest of: (i) return due date if registrant at time of qualifying supply (or 1 month after period end if non-registrant) for the recipient's reporting period in which tax would absent s. 167.11 have become payable, (ii) 1 year after royal assent, or (iii) the day the Minister may determine on application of the recipient" = true ∧
    x.premise "(b) qualifying supply is made on or before the day that is 1 year after recipient first received an elected qualifying supply" = true ∧
    x.premise "(c) no s. 167(1.1) election made on or before the filing day for the same qualifying supply" = true ∧
    x.defeats "167.11(2)" = false ∧
    x.candidate "Validity conditions for s. 167.11(2) joint election: valid only if (a) recipient files in prescribed form/info by the latest of (i) registrant return due date (or 1 month after period end for non-registrant at the time of qualifying supply) for the recipient's reporting period in which tax would absent s. 167.11 have become payable, (ii) 1 year after royal assent, or (iii) the day the Minister may determine on application of the recipient; (b) qualifying supply is made on or before the day that is 1 year after the recipient first received an elected qualifying supply; and (c) recipient has not made a s. 167(1.1) election on or before the filing day for the same supply." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_167_11_7, and_assoc]

end rule_ETA_167_11_7

namespace rule_ETA_167_2_1

abbrev CaseFacts := Findings (EtaPosCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_167_2_1.etaPosCond.any (evalEtaPosCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_167_2_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a non-resident recipient of a convention admission" = true ∧
    x.premise "sponsor of a convention makes a taxable supply of an admission to the convention to a non-resident person" = true ∧
    x.premise "effect: excluded base equals (a) 100% of convention facility / non-food related convention supply consideration PLUS (b) 50% of food, beverage, or catering related convention supply consideration" = true ∧
    x.defeats "165(1)" = false ∧
    x.defeats "165(2)" = false ∧
    x.candidate "Non-resident convention admissions: where a convention sponsor makes a taxable supply of an admission to a non-resident, tax calculation excludes the sum of (a) 100% of consideration reasonably attributable to the convention facility or non-food/beverage/catering related convention supplies (`facilityAndOtherConsideration`), and (b) 50% of consideration reasonably attributable to related convention supplies that are food, beverages, or catering (`foodConsideration`). Both limbs are carried in the typed formula." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_167_2_1, and_assoc]

end rule_ETA_167_2_1

namespace rule_ETA_167_2_2

abbrev CaseFacts := Findings (EtaPosCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_167_2_2.etaPosCond.any (evalEtaPosCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_167_2_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a non-resident exhibitor at a convention" = true ∧
    x.premise "sponsor of a convention makes a taxable supply by lease, licence, or similar arrangement of real property to a non-resident" = true ∧
    x.premise "real property is acquired exclusively as a site for promoting property, services, or a business of the non-resident at the convention" = true ∧
    x.premise "covers both the real-property site supply and sponsor supplies of related convention supplies to that exhibitor" = true ∧
    x.defeats "165(1)" = false ∧
    x.defeats "165(2)" = false ∧
    x.candidate "Supplies to non-resident convention exhibitors: where a convention sponsor makes a taxable supply by lease, licence, or similar arrangement of real property to a non-resident exclusively as a promotional convention site, no tax is payable on that site supply or on any supply by the sponsor to that non-resident of related convention supplies." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_167_2_2, and_assoc]

end rule_ETA_167_2_2

namespace rule_ETA_168_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_168_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the recipient of a taxable supply" = true ∧
    x.performed "General timing rule: Division II tax on a taxable supply is payable by the recipient on the earlier of the day consideration is paid and the day consideration becomes due (when consideration 'becomes due' is governed by s. 152, outside this block)." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_168_1, and_assoc]

end rule_ETA_168_1

namespace rule_ETA_168_2

abbrev CaseFacts := Findings (EtaPosCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_168_2.etaPosCond.any (evalEtaPosCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_168_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the recipient of a taxable supply with partial consideration" = true ∧
    x.premise "consideration for a taxable supply is paid or becomes due on more than one day" = true ∧
    x.performed "Partial consideration timing: notwithstanding s. 168(1), where consideration is paid or becomes due on more than one day, Division II tax is payable on each earlier-of-paid-or-due day calculated on the value of the part paid or becoming due that day." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_168_2, and_assoc]

end rule_ETA_168_2

namespace rule_ETA_168_3

abbrev CaseFacts := Findings (EtaPosCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_168_3.etaPosCond.any (evalEtaPosCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_168_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the recipient of a completed supply" = true ∧
    x.premise "all or part of consideration has not been paid or become due on or before the last day of the calendar month immediately following the trigger month" = true ∧
    x.premise "(a) TPP sale (other than (b) or (c)): ownership or possession transferred" = true ∧
    x.premise "(b) TPP sale on approval, consignment, sale-or-return basis, or other similar terms: recipient acquires ownership or supplies to a third party" = true ∧
    x.premise "(c)(i) written agreement for construction, renovation, alteration, or repair of any real property (any duration): work substantially completed" = true ∧
    x.premise "(c)(ii) written agreement for construction, renovation, alteration, or repair of any ship or other marine vessel reasonably expected to require > 3 months to complete: work substantially completed" = true ∧
    x.performed "Override timing on completed supplies: notwithstanding ss. 168(1) and (2), where all or part of consideration has not been paid or become due on or before the last day of the calendar month immediately following the trigger month, tax under Division II calculated on the value of that consideration or part is payable on that day; triggers are (a) TPP sale: ownership or possession transferred, (b) TPP sale on approval, consignment, sale-or-return, or other similar terms: recipient acquires ownership or supplies to a third party, or (c) written agreement for construction, renovation, alteration, or repair of (i) any real property (no duration threshold), or (ii) any ship or other marine vessel where work is reasonably expected to require > 3 months (both EN XML Subparagraph (ii) and FR 'dans ce dernier cas' attach the > 3 months test to ships/vessels only): work is substantially completed." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_168_3, and_assoc]

end rule_ETA_168_3

namespace rule_ETA_168_4

abbrev CaseFacts := Findings (EtaPosCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_168_4.etaPosCond.any (evalEtaPosCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_168_4 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "supply of water, electricity, natural gas, steam, or any other property delivered or made available to the recipient on a continuous basis by wire, pipeline, or other conduit" = true ∧
    x.premise "supplier invoices the recipient in respect of that supply on a regular or periodic basis" = true ∧
    x.defeats "168(3)" = false ∧
    x.candidate "Continuous conduit supplies non-application of s. 168(3): s. 168(3) does not apply to water, electricity, natural gas, steam, or any other property delivered or made available to the recipient on a continuous basis by wire, pipeline, or other conduit where the supplier invoices the recipient on a regular or periodic basis." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_168_4, and_assoc]

end rule_ETA_168_4

namespace rule_ETA_168_5

abbrev CaseFacts := Findings (EtaPosCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_168_5.etaPosCond.any (evalEtaPosCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_168_5 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the recipient of a taxable sale of real property" = true ∧
    x.premise "(a) residential condominium unit with possession transferred after 1990 before registration -> earlier of ownership transfer and 60 days after registration" = true ∧
    x.premise "(b) any other real property sale -> earlier of ownership transfer and possession transfer under the agreement" = true ∧
    x.performed "Real property sale timing: notwithstanding ss. 168(1) and (2), Division II tax on a taxable sale of real property is payable (a) for a residential condominium unit where possession transfers after 1990 before condominium registration, on the earlier of ownership transfer and 60 days after condominium registration, and (b) in any other case, on the earlier of ownership transfer and possession transfer under the agreement ('condominium complex' is outside this block)." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_168_5, and_assoc]

end rule_ETA_168_5

namespace rule_ETA_168_6

abbrev CaseFacts := Findings (EtaPosCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_168_6.etaPosCond.any (evalEtaPosCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_168_6 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the recipient of a supply with unascertainable consideration" = true ∧
    x.premise "tax is payable on a day under s. 168(3) or (5) and value of consideration or part is not ascertainable on that day" = true ∧
    x.defeats "168(3)" = false ∧
    x.defeats "168(5)" = false ∧
    x.performed "Value not ascertainable on s. 168(3) or (5) day: where tax is payable on a day under s. 168(3) or (5) and all or part of the consideration is not ascertainable that day, (a) tax on the ascertainable part is payable that day, and (b) tax on the unascertainable part is payable on the day its value becomes ascertainable." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_168_6, and_assoc]

end rule_ETA_168_6

namespace rule_ETA_168_7

abbrev CaseFacts := Findings (EtaPosCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_168_7.etaPosCond.any (evalEtaPosCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_168_7 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the recipient retaining a holdback" = true ∧
    x.premise "recipient retains part of consideration pending full and satisfactory performance of the supply, or any part thereof, pursuant to (a) a federal or provincial Act, OR (b) a written construction/renovation/alteration/repair agreement for real property or a ship/marine vessel" = true ∧
    x.performed "Statutory or construction holdbacks: notwithstanding ss. 168(1), (2), (3), (5), and (6), where a recipient retains part of the consideration pending full and satisfactory performance of the supply, or any part thereof, pursuant to (a) a federal or provincial statute or (b) a written construction/renovation/alteration/repair agreement for real property or a ship/marine vessel, Division II tax on the retained part is payable on the earlier of the day it is paid and the day it becomes payable." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_168_7, and_assoc]

end rule_ETA_168_7

namespace rule_ETA_168_8

abbrev CaseFacts := Findings (EtaPosCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_168_8.etaPosCond.any (evalEtaPosCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_168_8 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "combined supply of service, personal property, or real property with unallocated consideration" = true ∧
    x.candidate "Combined supply characterization for s. 168: where a supply combines service, personal property, or real property without separately identifying consideration for each element, (a) if one element's value can reasonably be regarded as exceeding each other element's value, the whole supply is deemed to be only of that predominant element; (b) in any other case, deemed only real property if one element is real property, else only a service." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_168_8, and_assoc]

end rule_ETA_168_8

namespace rule_ETA_168_9

abbrev CaseFacts := Findings (EtaPosCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_168_9.etaPosCond.any (evalEtaPosCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_168_9 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "deposit other than a s. 137 covering or container deposit" = true ∧
    x.candidate "Deposits under s. 168: a deposit (whether refundable or not, other than a s. 137 container/covering deposit) is not considered consideration paid until the supplier applies the deposit as consideration for the supply. Section 137 is outside this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_168_9, and_assoc]

end rule_ETA_168_9

namespace rule_ETA_221_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_221_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "every person who makes a taxable supply" = true ∧
    x.performed "Mandatory collection of Division II tax: every person who makes a taxable supply shall, as agent of Her Majesty in right of Canada, collect the tax under Division II payable by the recipient in respect of the supply." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_221_1, and_assoc]

end rule_ETA_221_1

namespace rule_ETA_221_2

abbrev CaseFacts := Findings (EtaPosCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_221_2.etaPosCond.any (evalEtaPosCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_221_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a supplier (other than a prescribed supplier) making a taxable sale of real property" = true ∧
    x.premise "supplier is not a prescribed supplier" = true ∧
    x.premise "taxable supply of real property by way of sale" = true ∧
    x.premise "any of: (a) non-resident or s. 132(2)-only resident supplier, (b) registered recipient (if individual, not residential complex or cemetery/burial plot), (b.1) Schedule V Part I s. 2 election, or (c) prescribed recipient" = true ∧
    x.defeats "221(1)" = false ∧
    x.candidate "Real property sale collection exception: a supplier (other than a prescribed supplier) making a taxable sale of real property is not required to collect Division II tax where (a) supplier is non-resident or resident only under s. 132(2), (b) recipient is registered under Subdiv. D (and if an individual, property is neither a residential complex nor a cemetery/burial plot), (b.1) supplier and recipient made a Schedule V Part I s. 2 election, or (c) recipient is a prescribed recipient. Note: s. 221(2) relieves collection only; any recipient self-assessment duty lies outside this block (s. 228(4)), as do s. 132(2), Schedule V, and prescribed regulations." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_221_2, and_assoc]

end rule_ETA_221_2

namespace rule_ETA_221_2_1

abbrev CaseFacts := Findings (EtaPosCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_221_2_1.etaPosCond.any (evalEtaPosCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_221_2_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a supplier (other than a prescribed supplier) making a taxable supply of an emission allowance" = true ∧
    x.premise "supplier is not a prescribed supplier" = true ∧
    x.premise "taxable supply of an emission allowance" = true ∧
    x.defeats "221(1)" = false ∧
    x.candidate "Emission allowance collection exception: a supplier (other than a prescribed supplier) making a taxable supply of an emission allowance is not required to collect Division II tax (any recipient self-assessment duty lies outside this block)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_221_2_1, and_assoc]

end rule_ETA_221_2_1

namespace rule_ETA_221_3

abbrev CaseFacts := Findings (EtaPosCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_221_3.etaPosCond.any (evalEtaPosCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_221_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a carrier making a particular taxable supply of a service of transporting tangible personal property" = true ∧
    x.premise "(a) shipper provides a Schedule VI Part VII s. 7 declaration" = true ∧
    x.premise "(b) at or before the time the tax in respect of the particular supply becomes payable, carrier did not know and could not reasonably be expected to know that the property was not shipped for export, the transportation by the carrier was not part of a continuous outbound freight movement in respect of the property, or there had been or was to be any diversion to a final destination in Canada" = true ∧
    x.defeats "221(1)" = false ∧
    x.candidate "Carrier export-declaration collection exception: a carrier making a particular taxable supply of a TPP transportation service is not required to collect tax in respect of the particular supply (or any incidental supply) where (a) provided a Schedule VI Part VII s. 7 shipper declaration, and (b) at or before the time the tax in respect of the particular supply becomes payable the carrier did not know and could not reasonably be expected to know that the property was not shipped for export, the transportation by the carrier was not part of a continuous outbound freight movement in respect of the property, or there had been or was to be any diversion of the property to a final destination in Canada. Schedule VI Part VII is outside this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_221_3, and_assoc]

end rule_ETA_221_3

namespace rule_ETA_221_4_COFM

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_221_4_COFM x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In s. 221(3), “continuous outbound freight movement” has the same meaning as in Part VII of Schedule VI (outside this block)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_221_4_COFM, and_assoc]

end rule_ETA_221_4_COFM

namespace rule_ETA_221_4_SHIPPER

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_221_4_SHIPPER x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In s. 221(3), “shipper” has the same meaning as in Part VII of Schedule VI (outside this block)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaChargingPlaceOfSupply.rule_ETA_221_4_SHIPPER, and_assoc]

end rule_ETA_221_4_SHIPPER

end CaLaw.Semantics.NextOtherEtaChargingPlaceOfSupply
