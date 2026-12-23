import CaLaw.Rules.EtaRegistrationFiling
import CaLaw.Semantics.NextOther

namespace CaLaw.Semantics.NextOtherEtaRegistrationFiling
open CaLaw.Semantics.NextOther CaLaw.Rules
set_option maxRecDepth 8192
set_option maxHeartbeats 1000000

namespace rule_RF_123_AMOUNT

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_AMOUNT x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “amount” means money, property, or a service, expressed in terms of the amount of money or the value in terms of money of the property or service." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_AMOUNT, and_assoc]

end rule_RF_123_AMOUNT

namespace rule_RF_123_BUSINESS

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_BUSINESS.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_BUSINESS x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "excludes an office or employment" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “business” includes a profession, calling, trade, manufacture, or undertaking of any kind whatever (whether or not engaged in for profit (FR 'avec ou sans but lucratif' resolves EN 'whether the activity or undertaking is engaged in for profit')), and any regular or continuous activity involving the supply of property by way of lease, licence, or similar arrangement, but excludes an office or employment (the s. 123(1) definition of 'office' is outside this block)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_BUSINESS, and_assoc]

end rule_RF_123_BUSINESS

namespace rule_RF_123_CAPITAL_PROPERTY

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_CAPITAL_PROPERTY.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_CAPITAL_PROPERTY x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "excludes Schedule II Class 12, 14, 14.1, and 44 property under the Income Tax Regulations" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “capital property” of a person means property that is (or would be if the person were an Income Tax Act taxpayer) capital property under the Income Tax Act, other than property in Class 12, 14, 14.1, or 44 of Schedule II to the Income Tax Regulations. External ITA and Regulations classes are outside this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_CAPITAL_PROPERTY, and_assoc]

end rule_RF_123_CAPITAL_PROPERTY

namespace rule_RF_123_COMMERCIAL_ACTIVITY

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_COMMERCIAL_ACTIVITY.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_COMMERCIAL_ACTIVITY x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a) business carried on by the person (excluding no-REOP business by individual, personal trust, or all-individual partnership), except to the extent to which the business involves making exempt supplies" = true ∧
    x.premise "(b) adventure or concern in the nature of trade (excluding no-REOP adventure/concern by individual, personal trust, or all-individual partnership), except to the extent to which the adventure or concern involves making exempt supplies" = true ∧
    x.premise "(c) making of a supply (other than an exempt supply) by the person of real property of the person, including anything done by the person in the course of or in connection with making that supply" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “commercial activity” of a person means (a) a business carried on by the person (other than a no-REOP business carried on by an individual, personal trust, or all-individual partnership), except to the extent to which the business involves the making of exempt supplies by the person, (b) an adventure or concern of the person in the nature of trade (other than a no-REOP adventure/concern by an individual, personal trust, or all-individual partnership), except to the extent to which the adventure or concern involves the making of exempt supplies by the person, and (c) the making of a supply (other than an exempt supply) by the person of real property of the person, including anything done by the person in the course of or in connection with making that supply. Schedule V and 'personal trust' (s. 123(1)) are outside this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_COMMERCIAL_ACTIVITY, and_assoc]

end rule_RF_123_COMMERCIAL_ACTIVITY

namespace rule_RF_123_CONSIDERATION

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_CONSIDERATION x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “consideration” includes any amount that is payable for a supply by operation of law." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_CONSIDERATION, and_assoc]

end rule_RF_123_CONSIDERATION

namespace rule_RF_123_COURIER

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_COURIER x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “courier” has the meaning assigned by subsection 2(1) of the Customs Act (Customs Act is outside this block)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_COURIER, and_assoc]

end rule_RF_123_COURIER

namespace rule_RF_123_EMISSION_ALLOWANCE

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_EMISSION_ALLOWANCE.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_EMISSION_ALLOWANCE x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a) non-prescribed allowance, credit, or similar instrument satisfying all three cumulative limbs: (i) issued/created by or on behalf of a regulator or its board/commission/body/agency, (ii) usable to satisfy a requirement under a regulator's greenhouse-gas scheme or prescribed scheme, AND (iii) represents a specific quantity of greenhouse gas emissions expressed as carbon dioxide equivalent" = true ∧
    x.premise "OR (b) prescribed property" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “emission allowance” means (a) an allowance, credit or similar instrument (other than a prescribed allowance, credit or instrument) that (i) is issued or created by, or on behalf of, (A) a government, a government of a foreign country, a government of a political subdivision of a country, a supranational organization or an international organization (each referred to as a 'regulator'), (B) a board, commission or other body established by a regulator, or (C) an agency of a regulator, (ii) can be used to satisfy a requirement under (A) a scheme or arrangement implemented by, or on behalf of, a regulator to regulate greenhouse gas emissions, or (B) a prescribed scheme or arrangement, and (iii) represents a specific quantity of greenhouse gas emissions expressed as carbon dioxide equivalent, or (b) a prescribed property." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_EMISSION_ALLOWANCE, and_assoc]

end rule_RF_123_EMISSION_ALLOWANCE

namespace rule_RF_123_EXEMPT_SUPPLY

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_EXEMPT_SUPPLY x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “exempt supply” means a supply included in Schedule V (outside this block)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_EXEMPT_SUPPLY, and_assoc]

end rule_RF_123_EXEMPT_SUPPLY

namespace rule_RF_123_IMPROVEMENT

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_IMPROVEMENT.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_IMPROVEMENT x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "applies to the extent that the consideration paid or payable for the property, service, or imported goods is, or would be (if the person were a taxpayer under the Income Tax Act), included in determining the cost or adjusted cost base of the property for Income Tax Act purposes" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “improvement” in respect of property of a person means any property or service supplied to, or goods imported by, the person to improve the property, to the extent the consideration paid/payable or value of the goods is (or would be if an Income Tax Act taxpayer) included in determining the cost or, for capital property, the adjusted cost base under the Income Tax Act (outside this block)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_IMPROVEMENT, and_assoc]

end rule_RF_123_IMPROVEMENT

namespace rule_RF_123_INDIVIDUAL

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_INDIVIDUAL x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “individual” means a natural person (English version only — 'Version anglaise seulement' in the bilingual statute)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_INDIVIDUAL, and_assoc]

end rule_RF_123_INDIVIDUAL

namespace rule_RF_123_MINISTER

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_MINISTER x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “Minister” means the Minister of National Revenue." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_MINISTER, and_assoc]

end rule_RF_123_MINISTER

namespace rule_RF_123_MONTH

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_MONTH.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_MONTH x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a) ends on the day immediately before the same calendar day in the next calendar month" = true ∧
    x.premise "(b) if next calendar month has no such day -> ends on the last day of that next calendar month" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “month” means a period beginning on a particular day in a calendar month and ending on (a) the day immediately before the day in the next calendar month that has the same calendar number as the particular day, or (b) if the next calendar month does not have a day with that calendar number, the last day of that next calendar month." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_MONTH, and_assoc]

end rule_RF_123_MONTH

namespace rule_RF_123_MUNICIPALITY

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_MUNICIPALITY x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “municipality” means (a) an incorporated city, town, village, metropolitan authority, township, district, county or rural municipality or other incorporated municipal body however designated, and (b) such other local authority as the Minister may determine to be a municipality for the purposes of Part IX." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_MUNICIPALITY, and_assoc]

end rule_RF_123_MUNICIPALITY

namespace rule_RF_123_NON_RESIDENT

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_NON_RESIDENT x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “non-resident” means not resident in Canada (residence deeming rules live in s. 132, outside this block)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_NON_RESIDENT, and_assoc]

end rule_RF_123_NON_RESIDENT

namespace rule_RF_123_PARTICIPATING_PROV

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_PARTICIPATING_PROV.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_PARTICIPATING_PROV x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a) province or area referred to in Schedule VIII (excluding Nova Scotia and Newfoundland offshore areas except to the extent offshore activities are carried on there)" = true ∧
    x.premise "(b) prescribed province with a sales tax harmonization agreement with the government of the province relating to the new harmonized value-added tax system" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “participating province” means (a) a province or area referred to in Schedule VIII, excluding the Nova Scotia offshore area and the Newfoundland offshore area except to the extent that offshore activities are carried on in that area, and (b) if there is a sales tax harmonization agreement with the government of a province relating to the new harmonized value-added tax system and the province is a prescribed province, that province (Schedule VIII, offshore definitions, 'sales tax harmonization agreement', and 'new harmonized value-added tax system' are outside this block)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_PARTICIPATING_PROV, and_assoc]

end rule_RF_123_PARTICIPATING_PROV

namespace rule_RF_123_PE

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_PE.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_PE x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a) fixed place of business of the person through which the person makes supplies" = true ∧
    x.premise "(b) fixed place of business of another person (other than a broker, general commission agent, or other independent agent acting in the ordinary course of business) acting in Canada on behalf of the person through whom the person makes supplies in the ordinary course of business" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “permanent establishment” of a person means (a) a fixed place of business of the person (including a place of management, branch, office, factory, workshop, mine, oil/gas well, quarry, timberland, or other natural resource extraction site) through which the person makes supplies, or (b) a fixed place of business of another person (excluding a broker, general commission agent, or other independent agent acting in the ordinary course of business) acting in Canada on behalf of the person through whom the person makes supplies in the ordinary course of business. Bilingual parity note: FR para. (b) uses 'mandataire' (agent) and 'dans le cours normal de son entreprise' where EN says 'acting on behalf of'." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_PE, and_assoc]

end rule_RF_123_PE

namespace rule_RF_123_PERSON

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_PERSON x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “person” means an individual, partnership, corporation, estate of a deceased individual, trust, or a body that is a society, union, club, association, commission, or other organization of any kind. Bilingual parity note: FR omits 'society', renders 'estate of a deceased individual' as 'succession', and adds a sentence covering indefinite pronouns/impersonal formulations." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_PERSON, and_assoc]

end rule_RF_123_PERSON

namespace rule_RF_123_PERSONAL_PROPERTY

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_PERSONAL_PROPERTY x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “personal property” means property that is not real property." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_PERSONAL_PROPERTY, and_assoc]

end rule_RF_123_PERSONAL_PROPERTY

namespace rule_RF_123_PLACE_OF_AMUSEMENT

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_PLACE_OF_AMUSEMENT x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “place of amusement” means any premises or place (whether or not enclosed) at or in any part of which is staged or held any (a) film, slide show, sound and light, or similar presentation, (b) artistic, literary, theatrical, musical, or other performance, entertainment, or exhibition, (c) fair, circus, menagerie, rodeo, or similar event, or (d) race, game of chance, athletic contest, or other contest or game, and includes a museum, historical site, zoo, wildlife or other park, place where bets are placed, and any place, structure, apparatus, machine, or device whose purpose is to provide any type of amusement or recreation." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_PLACE_OF_AMUSEMENT, and_assoc]

end rule_RF_123_PLACE_OF_AMUSEMENT

namespace rule_RF_123_PRESCRIBED

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_PRESCRIBED x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “prescribed” means (a) for a form or the manner of filing a form, authorized by the Minister, (b) for the information to be given on or with a form, specified by the Minister, (c) for the manner of making or filing an election, authorized by the Minister, and (d) in any other case, prescribed by regulation or determined in accordance with rules prescribed by regulation (English version only)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_PRESCRIBED, and_assoc]

end rule_RF_123_PRESCRIBED

namespace rule_RF_123_PROPERTY

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_PROPERTY.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_PROPERTY x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "excludes money" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “property” means any property — real or personal, movable or immovable, tangible or intangible, corporeal or incorporeal — including a right or interest of any kind, a share, and a chose in action, but excluding money. Bilingual parity note: FR includes 'une action ou une part' and has no express 'chose in action'." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_PROPERTY, and_assoc]

end rule_RF_123_PROPERTY

namespace rule_RF_123_PROVINCE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_PROVINCE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “province” includes a participating province." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_PROVINCE, and_assoc]

end rule_RF_123_PROVINCE

namespace rule_RF_123_REAL_PROPERTY

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_REAL_PROPERTY x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “real property” includes (a) in respect of property in the Province of Quebec, immovable property and every lease thereof, (b) in respect of property in any other place in Canada, messuages, lands and tenements of every nature and description and every estate or interest in real property, whether legal or equitable, and (c) a mobile home, a floating home and any leasehold or proprietary interest therein ('mobile home', 'floating home', s. 142(3), and Schedule IX Part I s. 2 are outside this block)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_REAL_PROPERTY, and_assoc]

end rule_RF_123_REAL_PROPERTY

namespace rule_RF_123_RECIPIENT

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_RECIPIENT.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_RECIPIENT x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a) where consideration for the supply is payable under an agreement for the supply, the person who is liable under the agreement to pay that consideration" = true ∧
    x.premise "(b) where para. (a) does not apply and consideration is payable for the supply, the person who is liable to pay that consideration" = true ∧
    x.premise "(c) where no consideration is payable for the supply, the person to whom the property is delivered/made available or the service is rendered" = true ∧
    x.premise "any reference to a person to whom a supply is made shall be read as a reference to the recipient of the supply" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “recipient” of a supply means (a) where consideration is payable under an agreement, the person liable under the agreement to pay it, (b) otherwise where consideration is payable, the person liable to pay it, and (c) where no consideration is payable, the person to whom property is delivered/made available (sale), possession/use is given/made available (non-sale), or the service is rendered; any reference to a person to whom a supply is made is read as a reference to the recipient." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_RECIPIENT, and_assoc]

end rule_RF_123_RECIPIENT

namespace rule_RF_123_REGISTRANT

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_REGISTRANT x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “registrant” means a person who is registered, or who is required to be registered, under Subdivision D of Division V (ss. 240 to 242 are encoded in this block)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_REGISTRANT, and_assoc]

end rule_RF_123_REGISTRANT

namespace rule_RF_123_REPORTING_PERIOD

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_REPORTING_PERIOD x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “reporting period” of a person means the reporting period of the person as determined under sections 211.18 and 245 to 251 (s. 211.18 is outside this block; ss. 245 to 251 are encoded in this block)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_REPORTING_PERIOD, and_assoc]

end rule_RF_123_REPORTING_PERIOD

namespace rule_RF_123_RES_COMPLEX

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_RES_COMPLEX.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_RES_COMPLEX x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "includes (a) building part with residential unit(s), (b) semi-detached/rowhouse/condo unit, (c) whole building/premises owned by or sold to an individual used primarily as residence, (d) mobile home (excluding residential trailer park site land), (e) floating home" = true ∧
    x.premise "excludes hotel, motel, inn, boarding house, lodging house, or similar premises where NOT described in para. (c) AND all or substantially all leases/licences provide or are expected to provide continuous possession or use of < 60 days" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “residential complex” means (a) that part of a building in which one or more residential units are located, together with reasonably necessary common areas, appurtenances, contiguous land, and proportionate subjacent land, (b) that part of a building that is (i) the whole or part of a semi-detached house, rowhouse unit, residential condominium unit, or other similar premises that is, or is intended to be, a separate parcel or other division of real property owned, or intended to be owned, apart from any other unit in the building, and (ii) a residential unit, together with attributable reasonably necessary common areas, appurtenances, and subjacent/contiguous land, (c) the whole of a building in (a) or premises in (b)(i) owned by or supplied by way of sale to an individual and used primarily as a residence of the individual, a related individual, or a former spouse/common-law partner (together with reasonably necessary appurtenances, common areas where applicable, and subjacent/contiguous land), (d) a mobile home (with appurtenances and reasonably necessary subjacent/contiguous land when affixed outside a residential trailer park site), and (e) a floating home — excluding a building or part of a building (and attributable land and appurtenances) that is a hotel, motel, inn, boarding house, lodging house (FR: 'pension ou gîte semblable'), or other similar premises where the building is NOT described in para. (c) and all or substantially all leases, licences, or similar arrangements provide (or are expected to provide) continuous possession or use of less than 60 days ('residential unit', 'residential condominium unit', 'mobile home', 'floating home', 'residential trailer park', and 'common-law partner' are outside this block)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_RES_COMPLEX, and_assoc]

end rule_RF_123_RES_COMPLEX

namespace rule_RF_123_SALE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_SALE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “sale” of property includes any transfer of ownership of the property and any transfer of possession under an agreement to transfer ownership." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_SALE, and_assoc]

end rule_RF_123_SALE

namespace rule_RF_123_SERVICE

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_SERVICE.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_SERVICE x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "excludes (a) property, (b) money, and (c) employee services supplied to an employer in relation to office or employment" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “service” means anything other than (a) property, (b) money, and (c) anything that is supplied to an employer by a person who is or agrees to become an employee of the employer in the course of or in relation to the office or employment of that person ('employer' and 'office' are outside this block)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_SERVICE, and_assoc]

end rule_RF_123_SERVICE

namespace rule_RF_123_SMALL_SUPPLIER

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_SMALL_SUPPLIER x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “small supplier”, at any time, means a person who is at that time a small supplier under section 148 or 148.1 (encoded in this block; bilingual parity note: FR omits 'at any time ... at that time')." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_SMALL_SUPPLIER, and_assoc]

end rule_RF_123_SMALL_SUPPLIER

namespace rule_RF_123_SUPPLIER

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_SUPPLIER x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “supplier” in respect of a supply means the person making the supply (English version only — 'Version anglaise seulement' in the bilingual statute)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_SUPPLIER, and_assoc]

end rule_RF_123_SUPPLIER

namespace rule_RF_123_SUPPLY

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_SUPPLY x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "sections 133 and 134" = false ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “supply” means, subject to sections 133 and 134, the provision of property or a service in any manner, including sale, transfer, barter, exchange, licence, rental, lease, gift, or disposition. Sections 133 and 134 are outside this block." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_SUPPLY, and_assoc]

end rule_RF_123_SUPPLY

namespace rule_RF_123_TAX

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_TAX x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “tax” means tax payable under Part IX." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_TAX, and_assoc]

end rule_RF_123_TAX

namespace rule_RF_123_TAXABLE_SUPPLY

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_TAXABLE_SUPPLY x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “taxable supply” means a supply that is made in the course of a commercial activity." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_TAXABLE_SUPPLY, and_assoc]

end rule_RF_123_TAXABLE_SUPPLY

namespace rule_RF_123_ASSESSMENT

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_ASSESSMENT x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “assessment” means an assessment under Part IX and includes a reassessment under Part IX." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_ASSESSMENT, and_assoc]

end rule_RF_123_ASSESSMENT

namespace rule_RF_123_CALENDAR_QUARTER

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_CALENDAR_QUARTER x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “calendar quarter” means a period of three months beginning on the first day of January, April, July or October in each calendar year." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_CALENDAR_QUARTER, and_assoc]

end rule_RF_123_CALENDAR_QUARTER

namespace rule_RF_123_CHARITY

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_CHARITY.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_CHARITY x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "carve-out: does not include a public institution" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “charity” means a registered charity or registered Canadian amateur athletic association within the meaning of Income Tax Act s. 248(1), but does not include a public institution (Income Tax Act s. 248(1) is outside this block)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_CHARITY, and_assoc]

end rule_RF_123_CHARITY

namespace rule_RF_123_CREDIT_NOTE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_CREDIT_NOTE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “credit note” means a credit note issued under subsection 232(3) (s. 232 is outside this block)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_CREDIT_NOTE, and_assoc]

end rule_RF_123_CREDIT_NOTE

namespace rule_RF_123_DEBIT_NOTE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_DEBIT_NOTE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “debit note” means a debit note issued under subsection 232(3) (s. 232 is outside this block)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_DEBIT_NOTE, and_assoc]

end rule_RF_123_DEBIT_NOTE

namespace rule_RF_123_EMPLOYEE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_EMPLOYEE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “employee” includes an officer ('officer' in s. 123(1) is outside this block). Bilingual divergence: FR reads 'Est assimilée à un salarié la personne qui reçoit un traitement, une rémunération ou toute autre rétribution' (reaching officers via remuneration received rather than holding an office)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_EMPLOYEE, and_assoc]

end rule_RF_123_EMPLOYEE

namespace rule_RF_123_EXPORT

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_EXPORT x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “export” means export from Canada." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_EXPORT, and_assoc]

end rule_RF_123_EXPORT

namespace rule_RF_123_FINANCIAL_INSTITUTION

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_FINANCIAL_INSTITUTION x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “financial institution”, at any time, means a person who is at that time a financial institution under section 149 (s. 149 is outside this block)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_FINANCIAL_INSTITUTION, and_assoc]

end rule_RF_123_FINANCIAL_INSTITUTION

namespace rule_RF_123_FINANCIAL_SERVICE

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_FINANCIAL_SERVICE.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_FINANCIAL_SERVICE x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "includes listed financial activities in paras. (a)-(m)" = true ∧
    x.premise "excludes paras. (n)-(t) (investment/asset management, administrative/clearing services, taxable-deemed services, prescribed services)" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “financial service” means any service listed in paras. (a)–(m) (including money exchange/transfer, account operation, lending/borrowing/issuing/transferring/underwriting financial instruments, dividends/interest/insurance claims, credit/charge card services, agreeing to provide or arranging for a listed service) and excludes paras. (n)–(t) (including investment/asset management, administrative/data-processing/clearing services, taxable-deemed services, and prescribed services; 'financial instrument' and detailed sub-paras. live outside this block)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_FINANCIAL_SERVICE, and_assoc]

end rule_RF_123_FINANCIAL_SERVICE

namespace rule_RF_123_FISCAL_MONTH

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_FISCAL_MONTH x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “fiscal month” of a person means a period determined under section 243 to be the fiscal month of the person (s. 243 is outside this block)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_FISCAL_MONTH, and_assoc]

end rule_RF_123_FISCAL_MONTH

namespace rule_RF_123_FISCAL_QUARTER

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_FISCAL_QUARTER x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “fiscal quarter” of a person means a period determined under section 243 to be the fiscal quarter of the person (s. 243 is outside this block)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_FISCAL_QUARTER, and_assoc]

end rule_RF_123_FISCAL_QUARTER

namespace rule_RF_123_FISCAL_YEAR

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_FISCAL_YEAR.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_FISCAL_YEAR x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a) if s. 244.1 applies to the person -> period determined under s. 244.1" = true ∧
    x.premise "(b) if s. 244.1 does not apply and a s. 244 election is in effect -> elected period" = true ∧
    x.premise "(c) in all other cases -> taxation year of the person" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “fiscal year” of a person means (a) if s. 244.1 applies, the period determined under s. 244.1, (b) if s. 244.1 does not apply and an election under s. 244 is in effect, the elected period, and (c) in all other cases, the taxation year of the person (ss. 244 and 244.1 are outside this block)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_FISCAL_YEAR, and_assoc]

end rule_RF_123_FISCAL_YEAR

namespace rule_RF_123_GAME_OF_CHANCE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_GAME_OF_CHANCE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “game of chance” means a lottery or other scheme under which prizes or winnings are awarded by way of chance or by way of a mixture of chance and other factors where the result depends more on chance than on the other factors." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_GAME_OF_CHANCE, and_assoc]

end rule_RF_123_GAME_OF_CHANCE

namespace rule_RF_123_GOVERNMENT

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_GOVERNMENT x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “government” means Her Majesty in right of Canada or a province." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_GOVERNMENT, and_assoc]

end rule_RF_123_GOVERNMENT

namespace rule_RF_123_IMPORT

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_IMPORT x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “import” means import into Canada." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_IMPORT, and_assoc]

end rule_RF_123_IMPORT

namespace rule_RF_123_LFI

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_LFI x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “listed financial institution” means a person referred to in paragraph 149(1)(a) (s. 149 is outside this block)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_LFI, and_assoc]

end rule_RF_123_LFI

namespace rule_RF_123_MONEY

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_MONEY.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_MONEY x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "carve-out: does not include currency whose fair market value exceeds its stated legal-tender value in the country of issuance or currency supplied or held for its numismatic value" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “money” includes any currency, cheque, promissory note, letter of credit, draft, traveller's cheque, bill of exchange, postal note, money order, postal remittance and other similar instrument, whether Canadian or foreign, excluding currency whose fair market value exceeds its stated legal-tender value in the country of issuance or that is supplied or held for its numismatic value." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_MONEY, and_assoc]

end rule_RF_123_MONEY

namespace rule_RF_123_PUBLIC_INSTITUTION

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_PUBLIC_INSTITUTION x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “public institution” means a registered charity (within the meaning assigned by Income Tax Act s. 248(1)) that is a school authority, a public college, a university, a hospital authority or a local authority determined under para. (b) of 'municipality' to be a municipality (school/hospital authority, public college, and university definitions in s. 123(1) are outside this block)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_PUBLIC_INSTITUTION, and_assoc]

end rule_RF_123_PUBLIC_INSTITUTION

namespace rule_RF_123_PSB

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_PSB x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “public service body” means a non-profit organization, a charity, a municipality, a school authority, a hospital authority, a public college or a university (non-profit organization, school/hospital authority, public college, and university definitions in s. 123(1) are outside this block)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_PSB, and_assoc]

end rule_RF_123_PSB

namespace rule_RF_123_SLFI

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_SLFI x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “selected listed financial institution” means, at any time, a listed financial institution who is at that time a selected listed financial institution under subsection 225.2(1) (s. 225.2 is outside this block; bilingual parity note: FR omits 'at any time ... at that time')." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_SLFI, and_assoc]

end rule_RF_123_SLFI

namespace rule_RF_123_TAXATION_YEAR

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_TAXATION_YEAR.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_TAXATION_YEAR x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a) ITA taxpayer (carve-out: excludes an unincorporated person exempt under ITA s. 149(1) from Part I tax on all or part of taxable income)" = true ∧
    x.premise "(b) ITA s. 249.1(1)(b)(ii) partnership -> fiscal period of the business" = true ∧
    x.premise "(c) in any other case -> hypothetical ITA corporate taxation year (excluding professional corporation under ITA s. 248(1))" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “taxation year” of a person means (a) where the person is a taxpayer within the meaning of that term in the Income Tax Act (other than an unincorporated person exempt because of ITA s. 149(1) from Part I tax on all or part of taxable income), the ITA taxation year, (b) where the person is a partnership described in ITA s. 249.1(1)(b)(ii), the fiscal period of its business under s. 249.1(1), and (c) in any other case, the period that would be the ITA taxation year if the person were a corporation other than a professional corporation (within the meaning assigned by subsection 248(1) of that Act) (Income Tax Act is outside this block)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_TAXATION_YEAR, and_assoc]

end rule_RF_123_TAXATION_YEAR

namespace rule_RF_123_TAXI_BUSINESS

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_TAXI_BUSINESS.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_TAXI_BUSINESS x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a) regulated taxi passenger-transport business in Canada, OR" = true ∧
    x.premise "(b) platform-arranged motor-vehicle passenger transport in a municipality/environs (carve-outs for para. (b) only: excludes (i) non-taxable-supply part, (ii) sightseeing or elementary/secondary school transport, (iii) prescribed business/activity)" = true ∧
    x.candidate "In section 121, Part IX and Schedules V to X, “taxi business” means (a) a business carried on in Canada of transporting passengers by taxi or other similar vehicle for fares regulated under Canadian or provincial law, or (b) a business carried on in Canada by a person of transporting passengers for fares by a motor vehicle that would be an ITA s. 248(1) 'automobile' (read without 'a motor vehicle acquired primarily for use as a taxi,' in EN para. (c) and without EN para. (e); FR cites paras. b) and d)) within a particular municipality and its environs if arranged or coordinated through an electronic platform or system, other than, for paragraph (b) only, (i) the part of the business that does not involve the making of taxable supplies by the person, (ii) the operation of a sightseeing service or elementary/secondary school transportation, or (iii) a prescribed business or prescribed activity of a business (Income Tax Act s. 248(1) is outside this block)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_123_TAXI_BUSINESS, and_assoc]

end rule_RF_123_TAXI_BUSINESS

namespace rule_RF_148_1

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_148_1.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_148_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person other than a public service body" = true ∧
    x.premise "person is not a public service body (public service bodies use RF-148-1-PSB with $50,000)" = true ∧
    x.premise "value of four-quarter worldwide taxable-supply consideration of person + associates at beginning of particular quarter (excluding s. 167.1 goodwill, financial services, and capital property sales) <= $30,000 + prizes" = true ∧
    x.premise "prizes = money paid or payable, and consideration paid or payable for property or a service given, as a prize or winnings in a game (or in satisfaction of a bet) for which the person or associate made a taxable supply of a right to participate (or deemed s. 187 supply) in the four preceding calendar quarters; zero if no such supply was made" = true ∧
    x.candidate "Small supplier four-quarter test (general, $30,000): for Part IX, a person (other than a public service body) is a small supplier throughout a particular calendar quarter and the first month immediately following that quarter if total value of the consideration (excluding s. 167.1 goodwill, financial services, and sales of capital property of the person or associate) that became due or was paid without becoming due in the immediately preceding four calendar quarters to the person or an associate (at the beginning of the particular quarter) for worldwide taxable supplies does not exceed `$30,000 + prizes` (EN paras. (b)-(c); FR paras. a)-b)). Here `prizes` is total money paid or payable, and consideration paid or payable for property or a service given, whenever paid or payable, as a prize or winnings in a game of chance (or in satisfaction of a bet) for which the person or associate made a taxable supply of a right to participate (or a deemed s. 187 taxable supply) in those four preceding calendar quarters (zero if no such supply was made). See RF-148-2 and RF-148-3, whose override edges point here. Sections 167.1 and 187 are outside this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_148_1, and_assoc]

end rule_RF_148_1

namespace rule_RF_148_1_PSB

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_148_1_PSB.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_148_1_PSB x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a public service body" = true ∧
    x.premise "person is a public service body" = true ∧
    x.premise "value of four-quarter worldwide taxable-supply consideration of person + associates at beginning of particular quarter (excluding s. 167.1 goodwill, financial services, and capital property sales) <= $50,000 + prizes" = true ∧
    x.premise "prizes = money paid or payable, and consideration paid or payable for property or a service given, as a prize or winnings in a game (or in satisfaction of a bet) for which the person or associate made a taxable supply (or deemed s. 187 supply) in the four preceding calendar quarters; zero if no such supply was made" = true ∧
    x.candidate "Small supplier four-quarter test (public service body, $50,000): for Part IX, a public service body is a small supplier throughout a particular calendar quarter and the first month immediately following that quarter if total value of the consideration (excluding s. 167.1 goodwill, financial services, and sales of capital property of the person or associate) that became due or was paid without becoming due in the immediately preceding four calendar quarters to the person or an associate (at the beginning of the particular quarter) for worldwide taxable supplies does not exceed `$50,000 + prizes`, where `prizes` is total money paid or payable, and consideration paid or payable for property or a service given (whenever paid or payable), as a prize or winnings in a game or bet for which the person or associate made a taxable supply (or deemed s. 187 supply) in those four preceding calendar quarters. See RF-148-2-PSB and RF-148-3, whose override edges point here." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_148_1_PSB, and_assoc]

end rule_RF_148_1_PSB

namespace rule_RF_148_2

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_148_2.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_148_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person other than a public service body" = true ∧
    x.premise "person is not a public service body (public service bodies use RF-148-2-PSB with $50,000)" = true ∧
    x.premise "value of single-quarter worldwide taxable-supply consideration to the person or an associate of the person at the beginning of that calendar quarter (excluding s. 167.1 goodwill, financial services, and capital property sales) > $30,000 + prizes" = true ∧
    x.premise "prizes = money paid or payable, and consideration paid or payable for property or a service given (whenever paid or payable), as a prize or winnings in a game or bet for which the person or associate made a taxable supply (or deemed s. 187 supply) in that calendar quarter; zero if no such supply was made" = true ∧
    x.premise "loss of small supplier status applies throughout the period beginning immediately before that time and ending on the last day of the calendar quarter" = true ∧
    x.candidate "Single-quarter small supplier loss (general, $30,000): notwithstanding s. 148(1), where at any time in a calendar quarter the total value of the consideration (excluding s. 167.1 goodwill, financial services, and sales of capital property of the person or associate) that became due or was paid without becoming due in that calendar quarter to a person (other than a public service body) or an associate of the person at the beginning of that calendar quarter for worldwide taxable supplies exceeds `$30,000 + prizes` — where `prizes` is total money paid or payable, and consideration paid or payable for property or a service given (whenever paid or payable), as a prize or winnings in a game or bet for which the person or associate made a taxable supply (or deemed s. 187 supply) in that calendar quarter — the person is NOT a small supplier throughout the period beginning immediately before that time and ending on the last day of the calendar quarter. Sections 167.1 and 187 are outside this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_148_2, and_assoc]

end rule_RF_148_2

namespace rule_RF_148_2_PSB

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_148_2_PSB.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_148_2_PSB x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a public service body" = true ∧
    x.premise "person is a public service body" = true ∧
    x.premise "value of single-quarter worldwide taxable-supply consideration to the public service body or an associate at the beginning of that calendar quarter (excluding s. 167.1 goodwill, financial services, and capital property sales) > $50,000 + prizes" = true ∧
    x.premise "prizes = money paid or payable, and consideration paid or payable for property or a service given (whenever paid or payable), as a prize or winnings in a game or bet for which the person or associate made a taxable supply (or deemed s. 187 supply) in that calendar quarter; zero if no such supply was made" = true ∧
    x.premise "loss of small supplier status applies throughout the period beginning immediately before that time and ending on the last day of the calendar quarter" = true ∧
    x.candidate "Single-quarter small supplier loss (public service body, $50,000): notwithstanding s. 148(1), where at any time in a calendar quarter the total value of the consideration (excluding s. 167.1 goodwill, financial services, and sales of capital property of the person or associate) that became due or was paid without becoming due in that calendar quarter to a public service body or an associate of the person at the beginning of that calendar quarter for worldwide taxable supplies exceeds `$50,000 + prizes` — where `prizes` is total money paid or payable, and consideration paid or payable for property or a service given (whenever paid or payable), as a prize or winnings in a game or bet for which the person or associate made a taxable supply (or deemed s. 187 supply) in that calendar quarter — the public service body is NOT a small supplier throughout the period beginning immediately before that time and ending on the last day of the calendar quarter. Sections 167.1 and 187 are outside this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_148_2_PSB, and_assoc]

end rule_RF_148_2_PSB

namespace rule_RF_148_3

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_148_3.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_148_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a) person registered under Subdivision E of Division II, OR" = true ∧
    x.premise "(b) non-resident making a supply in Canada of admissions in respect of a place of amusement, seminar, activity, or event whose only business carried on in Canada is the making of such supplies" = true ∧
    x.defeats "148(1)" = false ∧
    x.defeats "148(2)" = false ∧
    x.candidate "Non-application of s. 148 small supplier rules: s. 148 does not apply to (a) a person registered under Subdivision E of Division II (outside this block), or (b) a non-resident person that makes a supply in Canada of admissions in respect of a place of amusement, a seminar, an activity, or an event and whose only business carried on in Canada (FR: 'dont la seule entreprise au Canada', omitting 'carried on') is the making of such supplies. Bilingual gap note: 'admission' has no English s. 123(1) definition; French s. 123(1) defines 'droit d’entrée' (right of access to, entry to, or attendance at the place, seminar, activity, or event), not separately encoded." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_148_3, and_assoc]

end rule_RF_148_3

namespace rule_RF_148_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_148_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 148, “associate” of a particular person at any time means another person who is associated at that time with the particular person (association rules in s. 127 are outside this block)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_148_4, and_assoc]

end rule_RF_148_4

namespace rule_RF_148_1_1

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_148_1_1.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_148_1_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(i) gifts, (ii) grants, and (v) other revenue are counted when received or receivable under the person's accounting method; (iii) itaRevenue and (iv) capitalGains are counted as included for the fiscal year under the Income Tax Act" = true ∧
    x.premise "excludes any amount already included under para. (a) for a preceding fiscal year" = true ∧
    x.premise "grants exclude refunds, rebates, or credits in respect of taxes, duties, or fees imposed by an Act of Parliament or a provincial legislature" = true ∧
    x.candidate "In section 148.1, “gross revenue” of a person for a fiscal year means the amount, if any, by which (a) the total of (i) gifts received or receivable (`gifts`), (ii) monetary grants, subsidies, forgivable loans, or other assistance (excluding refunds, rebates, or credits for taxes, duties, or fees imposed by an Act of Parliament or a provincial legislature) received or receivable from a government, municipality, or other public authority (`grants`), (iii) revenue included (or that would be included if the person were an ITA taxpayer) in determining income for the fiscal year from property, a business, an adventure or concern in the nature of trade, or other source not in (ii) (`itaRevenue`), (iv) ITA capital gains for the fiscal year from property dispositions (`capitalGains`), and (v) other revenue of any kind whatever (excluding ITA capital gain/loss amounts) received or receivable (`otherRevenue`) — none previously included under (a) for a preceding fiscal year — exceeds (b) total ITA capital losses for the fiscal year from property dispositions (`capitalLosses`). Income Tax Act is outside this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_148_1_1, and_assoc]

end rule_RF_148_1_1

namespace rule_RF_148_1_2

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_148_1_2.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_148_1_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "person is a charity or public institution at any time in the particular fiscal year" = true ∧
    x.premise "(a) first fiscal year of the person, OR (b) second fiscal year with first-year gross revenue <= $250,000, OR (c) third+ fiscal year with gross revenue <= $250,000 in either of the two immediately preceding fiscal years" = true ∧
    x.candidate "Charity and public institution gross-revenue small supplier test: for Part IX, a person that is a charity or a public institution at any time in a particular fiscal year (bilingual parity note: FR 'au cours duquel elle est' lacks 'at any time' and FR marginal note says 'réputés' though the text does not deem) is a small supplier throughout that fiscal year if (a) it is the person's first fiscal year, (b) it is the person's second fiscal year and gross revenue for the first fiscal year was $250,000 or less, or (c) it is a subsequent fiscal year and gross revenue for either of the two immediately preceding fiscal years was $250,000 or less." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_148_1_2, and_assoc]

end rule_RF_148_1_2

namespace rule_RF_225_1

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_225_1.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_225_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "subject to restrictions in ss. 225(2)-(6) and other Subdivision B rules (ss. 225-237)" = true ∧
    x.defeats "Subdivision B of Division V of Part IX (ss. 225-237)" = false ∧
    x.candidate "Net tax formula: subject to Subdivision B of Division V (ss. 225–237), the net tax for a particular reporting period of a person is the positive or negative amount `A - B` (unfloored bare subtraction; positive net tax is remittable under s. 228(2)/(2.3) and negative net tax is claimable as a net tax refund under s. 228(3)), where `A` is the total of (a) all amounts that became collectible and all other amounts collected in the period as or on account of Division II tax (`taxCollectibleOrCollected`) and (b) all required Part IX additions to net tax (`netTaxAdditions`), and `B` is the total of (a) all ITCs for the period or a preceding period claimed in the return (`itcClaimed`) and (b) all Part IX net tax deductions claimed in the return (`netTaxDeductions`). Specialized net tax regimes in ss. 225.1–227 and adjustments in ss. 230–237 are outside this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_225_1, and_assoc]

end rule_RF_225_1

namespace rule_RF_225_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_225_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person calculating net tax" = true ∧
    x.defeats "225(1)" = false ∧
    x.performed "No double inclusion in A: an amount shall not be included in total A in s. 225(1) for a reporting period to the extent it was included in total A for a preceding reporting period of the person." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_225_2, and_assoc]

end rule_RF_225_2

namespace rule_RF_225_3

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_225_3.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_225_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person calculating net tax" = true ∧
    x.premise "bars duplicate ITC or deduction claim in B for an amount already claimed in a preceding reporting period" = true ∧
    x.premise "exception if (a) prior disentitlement was solely for failing s. 169(4) requirements before filing that return AND (b) where claiming in a return for the particular period and the Minister has not disallowed it on assessment, written error report at/before filing plus payment with interest if within 3 months of s. 298(1) limitation expiry" = true ∧
    x.defeats "225(1)" = false ∧
    x.performed "No double claim in B: an amount shall not be included in total B in s. 225(1) for a particular reporting period to the extent it was claimed or included as an ITC or deduction in determining net tax for a preceding reporting period, UNLESS (a) the person was disentitled in the preceding period solely because the person did not satisfy the requirements of s. 169(4) before the return for that preceding period was filed, AND (b) where the person is claiming the amount in a return for the particular reporting period and the Minister has not disallowed the ITC in assessing net tax (FR: 'lors de l’établissement d’une cotisation') for that preceding period, (i) the person reports the prior claiming error in writing to the Minister at or before filing the return, and (ii) if not reported at least 3 months before the s. 298(1) assessment limitation expires, the person pays the amount and any applicable interest to the Receiver General at or before filing. Sections 169(4) and 298(1) are outside this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_225_3, and_assoc]

end rule_RF_225_3

namespace rule_RF_225_3_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_225_3_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person calculating net tax" = true ∧
    x.defeats "225(1)" = false ∧
    x.performed "No inclusion in B for credited or recovered amounts: an amount shall not be included in total B in s. 225(1) for a reporting period to the extent that, before the end of the period, the amount (a) is included in an adjustment, refund, or credit for which a s. 232(3) credit note was received or debit note was issued by the person, or (b) was otherwise rebated, refunded, remitted, or recovered under the ETA or any other Act of Parliament." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_225_3_1, and_assoc]

end rule_RF_225_3_1

namespace rule_RF_225_4A_i

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_225_4A_i.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_225_4A_i x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a specified person claiming an ITC after late supplier billing" = true ∧
    x.premise "person is a specified person (s. 225(4.1)) during the particular reporting period" = true ∧
    x.premise "supplier did not charge the tax that became payable during the particular reporting period before the end of that period" = true ∧
    x.premise "person pays that tax after the end of the particular reporting period and before the ITC is claimed" = true ∧
    x.premise "deadline: earlier of (A) 2 years after fiscal year in which supplier charges tax and (B) 4 years after end of particular reporting period" = true ∧
    x.defeats "225(1)" = false ∧
    x.performed "Specified-person ITC time limit (late supplier billing): an ITC of a specified person (s. 225(4.1)) for property or a service supplied by a supplier who did not, before the end of the particular reporting period, charge the tax that became payable during that particular period — where the person pays that tax after the end of the particular reporting period and before the ITC is claimed — shall not be claimed (FR frames s. 225(4) as a filing duty 'doit produire une déclaration ... au plus tard') unless claimed in a Division V return filed on or before the earlier of (A) the return due date for the last reporting period ending within 2 years after the end of the person's fiscal year in which the supplier charges that tax, and (B) the return due date for the last reporting period ending within 4 years after the end of the particular reporting period." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_225_4A_i, and_assoc]

end rule_RF_225_4A_i

namespace rule_RF_225_4A_ii

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_225_4A_ii.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_225_4A_ii x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a specified person claiming an ITC erroneously claimed by another person" = true ∧
    x.premise "person is a specified person (s. 225(4.1)) during the particular reporting period" = true ∧
    x.premise "ITC was previously claimed within the 2-year window by another person who was not entitled to claim it" = true ∧
    x.premise "person has paid the tax payable in respect of the acquisition or importation of the property or service" = true ∧
    x.premise "deadline: return due date for last reporting period ending within 4 years after end of particular reporting period" = true ∧
    x.defeats "225(1)" = false ∧
    x.performed "Specified-person ITC time limit (prior erroneous claim by another person): an ITC of a specified person (s. 225(4.1)) that was claimed in a Division V return filed within the 2-year specified-person window by another person who was not entitled to claim it — where the person has paid the tax payable in respect of the acquisition or importation of the property or service — shall not be claimed unless claimed in a Division V return filed on or before the return due date for the last reporting period ending within 4 years after the end of the particular reporting period." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_225_4A_ii, and_assoc]

end rule_RF_225_4A_ii

namespace rule_RF_225_4A_iii

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_225_4A_iii.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_225_4A_iii x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a specified person claiming an ITC (general 2-year limit)" = true ∧
    x.premise "person is a specified person (s. 225(4.1)) during the particular reporting period and neither (a)(i) nor (a)(ii) applies" = true ∧
    x.premise "deadline: return due date for last reporting period ending within 2 years after end of the fiscal year including the particular reporting period" = true ∧
    x.defeats "225(1)" = false ∧
    x.performed "Specified-person ITC time limit (general 2-year rule): in any case not covered by s. 225(4)(a)(i) or (ii), an ITC of a specified person (s. 225(4.1)) for a particular reporting period shall not be claimed unless claimed in a Division V return filed on or before the return due date for the last reporting period ending within 2 years after the end of the person's fiscal year that includes the particular reporting period." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_225_4A_iii, and_assoc]

end rule_RF_225_4A_iii

namespace rule_RF_225_4B

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_225_4B.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_225_4B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a non-specified person claiming an ITC (general 4-year limit)" = true ∧
    x.premise "person is not a specified person (s. 225(4.1)) during the particular reporting period" = true ∧
    x.premise "deadline: return due date for last reporting period ending within 4 years after end of the particular reporting period" = true ∧
    x.defeats "225(1)" = false ∧
    x.performed "General ITC time limit (4 years): where the person is not a specified person (s. 225(4.1)) during the particular reporting period, an ITC for that period shall not be claimed unless claimed in a Division V return filed on or before the return due date for the last reporting period ending within 4 years after the end of the particular reporting period." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_225_4B, and_assoc]

end rule_RF_225_4B

namespace rule_RF_225_4C

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_225_4C.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_225_4C x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person claiming an ITC after post-4-year supplier assessment" = true ∧
    x.premise "(i) supplier did not charge the tax that became payable during the particular reporting period before end of the 4-year window AND discloses in writing that the Minister assessed the supplier for that tax" = true ∧
    x.premise "(ii) person pays that tax after the 4-year window and before the ITC is claimed" = true ∧
    x.premise "deadline: return due date for the reporting period in which the person pays that tax" = true ∧
    x.defeats "225(1)" = false ∧
    x.performed "Post-4-year supplier-assessment ITC window: where (i) a supplier did not, before the end of the last reporting period ending within 4 years after the particular reporting period, charge the tax that became payable during that particular period and discloses in writing to the person that the Minister has assessed the supplier (FR: 'a établi une cotisation' — omits explicitly stating the supplier was assessed) for that tax, and (ii) the person pays that tax after the end of that last reporting period and before claiming the ITC, the ITC shall not be claimed unless claimed in a Division V return filed on or before the return due date for the reporting period in which the person pays that tax." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_225_4C, and_assoc]

end rule_RF_225_4C

namespace rule_RF_225_4_1

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_225_4_1.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_225_4_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a) listed financial institution under s. 149(1)(a)(i)-(x), OR (b) s. 249(1) threshold amount > $6 million ($6,000,000) in both current and previous fiscal year" = true ∧
    x.premise "carve-out for non-149(1)(a)(i)-(x) persons: NOT a specified person if a charity during the period OR all or substantially all supplies (excluding financial services) in either of the 2 preceding fiscal years are taxable supplies" = true ∧
    x.candidate "Meaning of “specified person” for s. 225(4): a person is a specified person during a reporting period if (a) the person is a listed financial institution described in s. 149(1)(a)(i)–(x) during the period, or (b) the person's s. 249(1) threshold amounts exceed $6 million ($6,000,000) for BOTH the fiscal year that includes the period and the previous fiscal year — UNLESS (for a person not a s. 149(1)(a)(i)–(x) listed financial institution) the person is a charity during the period OR all or substantially all of its supplies (other than supplies of financial services) in either of the two immediately preceding fiscal years are taxable supplies." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_225_4_1, and_assoc]

end rule_RF_225_4_1

namespace rule_RF_225_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_225_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a registrant making an exempt sale of a residential complex" = true ∧
    x.defeats "225(1)" = false ∧
    x.performed "No post-transfer ITC on exempt sale of residential complex: where a registrant makes an exempt supply by way of sale of a residential complex, the registrant shall not claim an ITC in respect of (a) the last acquisition of the complex or (b) an improvement acquired, imported, or brought into a participating province after last acquisition, in a return filed on or after the day the registrant transfers ownership or possession of the complex to the recipient." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_225_5, and_assoc]

end rule_RF_225_5

namespace rule_RF_225_6A

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_225_6A.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_225_6A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a trustee or bankrupt registrant" = true ∧
    x.premise "trustee appointed under Bankruptcy and Insolvency Act for bankrupt registrant" = true ∧
    x.premise "return filed after appointment for a pre-appointment reporting period" = true ∧
    x.premise "carve-out: cap lifts if all pre-appointment returns are filed and all pre-appointment amounts are remitted/paid on or before filing" = true ∧
    x.defeats "225(1)" = false ∧
    x.performed "Bankruptcy cap on pre-appointment ITCs/deductions: where a Bankruptcy and Insolvency Act trustee is appointed for a bankrupt registrant, total ITCs claimed and amounts deducted in a return filed after appointment for a reporting period ending before appointment shall not exceed `preItcNetTax + priorPeriodAmountsRequiredToBeRemitted + priorPeriodPenaltyInterestInstalmentRepayment` — the total of (i) net tax for that period without ITCs/deductions and (ii) all amounts required under Part IX to be remitted for reporting periods ending before that period plus all amounts payable under Part IX as penalty, interest, an instalment of tax, or a repayment for those periods — UNLESS on or before filing that return all pre-appointment returns (including real property acquisitions) have been filed and all pre-appointment remittances, penalties, interest, instalments, and repayments have been remitted or paid. Bankruptcy and Insolvency Act is outside this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_225_6A, and_assoc]

end rule_RF_225_6A

namespace rule_RF_225_6B

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_225_6B.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_225_6B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a trustee or bankrupt registrant" = true ∧
    x.premise "trustee appointed under Bankruptcy and Insolvency Act for bankrupt registrant" = true ∧
    x.premise "pre-appointment ITC/deduction claimed in a return for a reporting period ending after appointment (FR: 'après le mandat du syndic')" = true ∧
    x.premise "carve-out: bar lifts if all pre-appointment returns are filed and all pre-appointment amounts are remitted/paid on or before filing" = true ∧
    x.defeats "225(1)" = false ∧
    x.performed "Bankruptcy bar on post-appointment claim of pre-appointment ITCs/deductions: where a Bankruptcy and Insolvency Act trustee is appointed for a bankrupt registrant, an ITC or net tax deduction for a reporting period ending before appointment shall not be claimed or deducted in a return for a reporting period ending after appointment (bilingual contestable point: FR reads 'qui prend fin après le mandat du syndic' — after the trustee's mandate — whereas FR (a) and the trailing 'unless' clause use 'nomination', supporting EN 'after the appointment'), UNLESS on or before filing that return all pre-appointment returns (including real property acquisitions) have been filed and all pre-appointment remittances, penalties, interest, instalments, and repayments have been remitted or paid." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_225_6B, and_assoc]

end rule_RF_225_6B

namespace rule_RF_228_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_228_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "every person required to file a Division V return" = true ∧
    x.defeats "228(2.1)(a)" = false ∧
    x.defeats "228(2.3)(a)" = false ∧
    x.performed "Calculation of net tax in return: every person required to file a return under Division V shall calculate the person's net tax for the reporting period in the return, except where s. 228(2.1) or s. 228(2.3) (SLFI interim/final returns) applies." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_228_1, and_assoc]

end rule_RF_228_1

namespace rule_RF_228_2

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_228_2.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_228_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person with positive net tax" = true ∧
    x.premise "net tax for the reporting period is a positive amount and s. 228(2.1)/(2.3) do not apply" = true ∧
    x.premise "(a) individual under s. 238(1)(a)(ii): remit on or before April 30 of following year; (b) otherwise: remit on or before return filing deadline" = true ∧
    x.defeats "228(2.1)(b)" = false ∧
    x.defeats "228(2.3)(b)" = false ∧
    x.performed "Remittance of positive net tax: where the net tax for a reporting period is a positive amount, the person shall (except where s. 228(2.1) or (2.3) applies; source note: FR reads 'sauf les paragraphes (2.1) ou (2.3) s’appliquent', missing 'si') remit that amount to the Receiver General (a) on or before April 30 of the following year if the person is an individual to whom s. 238(1)(a)(ii) applies (calendar-year individual who carried on a business with a June 15 ITA filing-due date), and (b) in any other case, on or before the day on or before which the return for that period is required to be filed." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_228_2, and_assoc]

end rule_RF_228_2

namespace rule_RF_228_2_1A_INT

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_228_2_1A_INT.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_228_2_1A_INT x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "person is an SLFI required to file an interim return under s. 238(2.1)" = true ∧
    x.premise "subject to s. 228(2.2) first-fiscal-year modification" = true ∧
    x.defeats "228(2.2)" = false ∧
    x.candidate "Part-wide definition of “interim net tax”: in Part IX, subject to s. 228(2.2), “interim net tax” (FR: 'taxe nette provisoire') of a selected listed financial institution required to file an interim return under s. 238(2.1) is the amount that would be the person's net tax for the reporting period if the description of C in s. 225.2(2) were read as the lesser of the financial institution's prescribed provincial percentage for the taxation year and for the immediately preceding taxation year (s. 225.2 and prescribed rules are outside this block)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_228_2_1A_INT, and_assoc]

end rule_RF_228_2_1A_INT

namespace rule_RF_228_2_1A

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_228_2_1A.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_228_2_1A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a selected listed financial institution filing an interim return" = true ∧
    x.premise "person is an SLFI required to file an interim return under s. 238(2.1)" = true ∧
    x.defeats "228(2.2)" = false ∧
    x.performed "SLFI interim net tax calculation duty: where a selected listed financial institution is required to file an interim return for a reporting period under s. 238(2.1), subject to s. 228(2.2), it shall calculate its interim net tax (RF-228-2.1A-INT) in the interim return." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_228_2_1A, and_assoc]

end rule_RF_228_2_1A

namespace rule_RF_228_2_1B

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_228_2_1B.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_228_2_1B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a selected listed financial institution with positive interim net tax" = true ∧
    x.premise "person is an SLFI required to file an interim return under s. 238(2.1)" = true ∧
    x.premise "interim net tax for the reporting period is a positive amount" = true ∧
    x.performed "SLFI interim payment: where a selected listed financial institution is required to file an interim return under s. 238(2.1) and its interim net tax for the reporting period is a positive amount, it shall pay that amount to the Receiver General on account of the net tax it is required to remit under s. 228(2.3)(b) on or before the interim return due date." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_228_2_1B, and_assoc]

end rule_RF_228_2_1B

namespace rule_RF_228_2_2

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_228_2_2.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_228_2_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "person becomes an SLFI during a reporting period ending in a fiscal year beginning on or after April 1, 1997" = true ∧
    x.defeats "228(2.1)(a)" = false ∧
    x.candidate "SLFI first-fiscal-year interim net tax modification: for s. 228(2.1)(a), where a person becomes a selected listed financial institution during a reporting period ending in a fiscal year beginning on or after April 1, 1997, interim net tax for each reporting period in that fiscal year is calculated as if the description of C in s. 225.2(2) read as the financial institution's prescribed participating-province percentage for the immediately preceding reporting period (s. 225.2 and prescribed rules are outside this block)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_228_2_2, and_assoc]

end rule_RF_228_2_2

namespace rule_RF_228_2_3A

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_228_2_3A.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_228_2_3A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a selected listed financial institution filing a final return" = true ∧
    x.premise "person is an SLFI required to file a final return under s. 238(2.1) for the reporting period" = true ∧
    x.performed "SLFI final net tax calculation: where a selected listed financial institution is required to file a final return under s. 238(2.1) for a reporting period, it shall calculate its net tax for the reporting period in the final return." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_228_2_3A, and_assoc]

end rule_RF_228_2_3A

namespace rule_RF_228_2_3B

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_228_2_3B.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_228_2_3B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a selected listed financial institution with positive net tax in a final return" = true ∧
    x.premise "person is an SLFI required to file a final return under s. 238(2.1)" = true ∧
    x.premise "net tax for the reporting period is a positive amount" = true ∧
    x.performed "SLFI final remittance: where a selected listed financial institution required to file a final return under s. 238(2.1) has a positive net tax for the reporting period, it shall remit that amount to the Receiver General on or before the final return due date." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_228_2_3B, and_assoc]

end rule_RF_228_2_3B

namespace rule_RF_228_2_3C

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_228_2_3C.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_228_2_3C x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a selected listed financial institution filing a final return" = true ∧
    x.premise "person is an SLFI required to file a final return under s. 238(2.1)" = true ∧
    x.performed "SLFI final return reporting of interim amounts: the selected listed financial institution shall report in its final return the positive amount, if any, paid on account of net tax under s. 228(2.1) or the negative amount, if any, claimed in the interim return as an interim net tax refund under s. 228(2.4) (whose magnitude is `absInterimNetTaxRefund` in s. 228(2.3)(d)/(3)(a))." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_228_2_3C, and_assoc]

end rule_RF_228_2_3C

namespace rule_RF_228_2_3D_i

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_228_2_3D_i.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_228_2_3D_i x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a selected listed financial institution that over-claimed an interim net tax refund" = true ∧
    x.premise "SLFI claimed an interim net tax refund under s. 228(2.4) (represented as positive magnitude `absInterimNetTaxRefund`)" = true ∧
    x.premise "absInterimNetTaxRefund exceeds the counterfactual net tax refund that s. 228(3) would give had no interim refund been claimed (`absNegativeNetTax`, 0 if net tax is not negative)" = true ∧
    x.defeats "228(3)(a)" = false ∧
    x.performed "SLFI repayment of excess interim refund: where a selected listed financial institution claimed an interim net tax refund under s. 228(2.4) (magnitude `absInterimNetTaxRefund`) that exceeds the net tax refund that would be payable under s. 228(3) had no interim refund been claimed (magnitude `absNegativeNetTax`, i.e., element A of s. 228(3)(a), or 0 when net tax is not negative), it shall pay the excess `excess(absInterimNetTaxRefund, absNegativeNetTax)` to the Receiver General on or before the final return due date. Contestable-overlap note: read literally, (d)(i) also bites when net tax is positive (where `absNegativeNetTax = 0`), overlapping (d)(ii); both demand the full interim refund, and (d)(i) is read as applying when net tax is not positive while (d)(ii) governs positive net tax." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_228_2_3D_i, and_assoc]

end rule_RF_228_2_3D_i

namespace rule_RF_228_2_3D_ii

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_228_2_3D_ii.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_228_2_3D_ii x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a selected listed financial institution with positive net tax after an interim refund" = true ∧
    x.premise "SLFI claimed an interim net tax refund under s. 228(2.4)" = true ∧
    x.premise "net tax for the reporting period is a positive amount" = true ∧
    x.performed "SLFI repayment of full interim refund on positive net tax: where a selected listed financial institution claimed an interim net tax refund under s. 228(2.4) and its net tax for the period is a positive amount, it shall pay an amount equal to the interim net tax refund (`absInterimNetTaxRefund`, positive magnitude) to the Receiver General on or before the final return due date." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_228_2_3D_ii, and_assoc]

end rule_RF_228_2_3D_ii

namespace rule_RF_228_2_4

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_228_2_4.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_228_2_4 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a selected listed financial institution with negative interim net tax" = true ∧
    x.premise "person is an SLFI whose interim net tax under s. 228(2.1)(a) is a negative amount" = true ∧
    x.premise "claimed in the interim return filed before the final return due date" = true ∧
    x.invoked "SLFI interim net tax refund claim: where interim net tax under s. 228(2.1)(a) is a negative amount, the selected listed financial institution may claim that amount (represented by positive magnitude `absInterimNetTaxRefund` in s. 228(2.3)(d) and s. 228(3)(a)) in the interim return filed before the final return due date as an interim net tax refund payable by the Minister." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_228_2_4, and_assoc]

end rule_RF_228_2_4

namespace rule_RF_228_3A

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_228_3A.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_228_3A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a selected listed financial institution filing a final return with negative net tax" = true ∧
    x.premise "net tax for the reporting period is a negative amount" = true ∧
    x.premise "person is an SLFI required to file a final return for the reporting period under s. 238(2.1)" = true ∧
    x.premise "absInterimNetTaxRefund is the positive magnitude of any interim net tax refund claimed under s. 228(2.4)" = true ∧
    x.invoked "SLFI final net tax refund claim: where net tax for a reporting period of a selected listed financial institution required to file a final return under s. 238(2.1) is a negative amount, it may claim in the final return as a net tax refund payable by the Minister the amount, if any (bilingual note: EN writes 'the amount, if any, determined by the formula A - B' while FR writes 'le résultat du calcul suivant ... A - B' with no 'éventuel'/'excédent'; `excess` matches EN and s. 228(2.3)(d)(i) clawback of overages), determined by `A - B` (`excess(absNegativeNetTax, absInterimNetTaxRefund)`), where `A` is the absolute value of that negative net tax and `B` is the magnitude (`absInterimNetTaxRefund`) of any interim net tax refund claimed under s. 228(2.4)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_228_3A, and_assoc]

end rule_RF_228_3A

namespace rule_RF_228_3B

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_228_3B.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_228_3B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person not required to file a final return for the period under s. 238(2.1)" = true ∧
    x.premise "net tax for the reporting period is a negative amount" = true ∧
    x.premise "person is not an SLFI required to file a final return for the reporting period under s. 238(2.1)" = true ∧
    x.invoked "General net tax refund claim: in any case other than s. 228(3)(a) (including an SLFI with a fiscal-year reporting period not filing a s. 238(2.1) final return), where net tax for a reporting period is a negative amount, the person may claim the amount of that negative net tax (magnitude `absNegativeNetTax`) in the return for that reporting period as a net tax refund payable by the Minister." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_228_3B, and_assoc]

end rule_RF_228_3B

namespace rule_RF_228_4A

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_228_4A.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_228_4A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a registrant acquiring real property or an emission allowance primarily for commercial activities" = true ∧
    x.premise "Division II tax payable on real property or emission allowance AND supplier not required to collect and not deemed to have collected the tax" = true ∧
    x.premise "person is a registrant who acquired the property for use or supply primarily in commercial activities" = true ∧
    x.performed "Self-assessment by registrant on real property or emission allowance: if Division II tax is payable by a registrant on a supply of real property or an emission allowance, the supplier is neither required to collect nor deemed to have collected the tax, and the registrant acquired the property for use or supply primarily in commercial activities, the registrant shall pay the tax to the Receiver General and report it in the return on or before the return due date for the reporting period in which tax became payable." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_228_4A, and_assoc]

end rule_RF_228_4A

namespace rule_RF_228_4B

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_228_4B.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_228_4B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "any other recipient of real property or an emission allowance where supplier does not collect tax" = true ∧
    x.premise "Division II tax payable on real property or emission allowance AND supplier not required to collect and not deemed to have collected the tax" = true ∧
    x.premise "s. 228(4)(a) does not apply" = true ∧
    x.performed "Self-assessment by non-registrant or non-commercial recipient on real property or emission allowance: in any case not covered by s. 228(4)(a) where Division II tax is payable on real property or an emission allowance and the supplier is neither required to collect nor deemed to have collected the tax, the person shall, on or before the last day of the month following the calendar month in which tax became payable, pay the tax to the Receiver General and file a prescribed return with the Minister." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_228_4B, and_assoc]

end rule_RF_228_4B

namespace rule_RF_228_6

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_228_6.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_228_6 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "person files return reporting an amount required to be remitted under s. 228(2)/(2.3) or paid under s. 228(2.1)/(4) or Division IV/IV.1" = true ∧
    x.premise "person claims a Part IX (other than Division III) refund or rebate payable at that time in that return or an accompanying return/application" = true ∧
    x.candidate "Set-off of refunds or rebates against remittance: where at any time a person files a return reporting a remittance amount required to be remitted under s. 228(2) or (2.3) or paid under s. 228(2.1) or (4) or Division IV or IV.1, and claims a Part IX (other than Division III) refund or rebate payable at that time in that return or in another return or application filed with it, the person is deemed to have remitted at that time on account of the remittance amount, and the Minister is deemed to have paid at that time on account of the refund or rebate, `lesser(remittanceAmount, refundOrRebate)`. Divisions III, IV, and IV.1 are outside this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_228_6, and_assoc]

end rule_RF_228_6

namespace rule_RF_228_7

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_228_7.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_228_7 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person remitting or paying tax" = true ∧
    x.premise "in prescribed circumstances and subject to prescribed conditions and rules" = true ∧
    x.defeats "prescribed conditions and rules" = false ∧
    x.invoked "Offset by another person's refund or rebate: a person may, in prescribed circumstances and subject to prescribed conditions and rules, reduce or offset tax required to be remitted under s. 228(2) or (2.3) or paid under s. 228(2.1) or (4) or Division IV or IV.1 at any time by the amount of any Part IX refund or rebate to which another person may at that time be entitled (prescribed regulations are outside this block)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_228_7, and_assoc]

end rule_RF_228_7

namespace rule_RF_229_1

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_229_1.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_229_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "net tax refund payable to the person is claimed in a return filed under Division V" = true ∧
    x.performed "Payment of net tax refund: where a net tax refund payable to a person is claimed in a Division V return, the Minister shall pay the refund to the person with all due dispatch after the return is filed (see ss. 229(2) and (2.1))." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_229_1, and_assoc]

end rule_RF_229_1

namespace rule_RF_229_2

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_229_2.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_229_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "any return of which the Minister has knowledge that is required to be filed at or before that time by the person under the Excise Tax Act, Income Tax Act, Air Travellers Security Charge Act, Excise Act, 2001, Underused Housing Tax Act, Select Luxury Items Tax Act, or Global Minimum Tax Act has not been filed with the Minister" = true ∧
    x.defeats "229(1)" = false ∧
    x.performed "Return-compliance restriction on net tax refund: a net tax refund shall not be paid under s. 229(1) at any time unless all returns of which the Minister has knowledge required to be filed at or before that time by the person under the Excise Tax Act, Income Tax Act, Air Travellers Security Charge Act, Excise Act, 2001, Underused Housing Tax Act, Select Luxury Items Tax Act, and Global Minimum Tax Act have been filed with the Minister (those external Acts are outside this block)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_229_2, and_assoc]

end rule_RF_229_2

namespace rule_RF_229_2_1

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_229_2_1.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_229_2_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "registrant's s. 240 contact, identification, and business-activity information is not provided or not accurate to the Minister's satisfaction" = true ∧
    x.defeats "229(1)" = false ∧
    x.candidate "Registration-information restriction on net tax refund: the Minister is not required to pay a net tax refund under s. 229(1) to a registrant unless satisfied that all contact, identification, and business-activity information required on the person's s. 240 registration application has been provided and is accurate." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_229_2_1, and_assoc]

end rule_RF_229_2_1

namespace rule_RF_229_3

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_229_3.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_229_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "a net tax refund for a reporting period is paid to the person under s. 229(1)" = true ∧
    x.performed "Interest on net tax refund: if a net tax refund is paid under s. 229(1), interest at the prescribed rate shall be paid to the person on the net tax refund (passive voice in both EN and FR; actor inferred as the Minister) for the period beginning 30 days after the later of the day the return is filed with the Minister and the day following the last day of the reporting period, and ending on the day the refund is paid (prescribed interest rate regulations are outside this block)." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_229_3, and_assoc]

end rule_RF_229_3

namespace rule_RF_238_1A_i

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_238_1A_i.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_238_1A_i x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a registrant that is a s. 149(1)(a)(i)-(x) listed financial institution with annual reporting" = true ∧
    x.premise "reporting period is (or would, in the absence of s. 251(1), be) the fiscal year" = true ∧
    x.premise "registrant is a listed financial institution described in s. 149(1)(a)(i)-(x)" = true ∧
    x.defeats "251(1)" = false ∧
    x.performed "Annual return filing deadline (LFI): every registrant whose reporting period is (or would, in the absence of s. 251(1), be) the fiscal year and that is a listed financial institution described in s. 149(1)(a)(i)–(x) shall file a return with the Minister within 6 months after the end of the year." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_238_1A_i, and_assoc]

end rule_RF_238_1A_i

namespace rule_RF_238_1A_ii

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_238_1A_ii.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_238_1A_ii x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual registrant with calendar-year business and June 15 ITA filing-due date" = true ∧
    x.premise "reporting period is (or would, in the absence of s. 251(1), be) the fiscal year and subpara. (i) does not apply" = true ∧
    x.premise "registrant is an individual whose fiscal year is a calendar year, carried on a business in the year for ITA purposes, and has an ITA filing-due date of June 15 of the following year" = true ∧
    x.defeats "251(1)" = false ∧
    x.performed "Annual return filing deadline (June 15 individual): every registrant (not covered by s. 238(1)(a)(i)) whose reporting period is (or would, in the absence of s. 251(1), be) the fiscal year, who is an individual with a calendar fiscal year who carried on a business in the year for ITA purposes and whose ITA filing-due date is June 15 of the following year, shall file a return with the Minister on or before June 15 of the following year." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_238_1A_ii, and_assoc]

end rule_RF_238_1A_ii

namespace rule_RF_238_1A_iii

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_238_1A_iii.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_238_1A_iii x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "any other registrant with annual reporting" = true ∧
    x.premise "reporting period is (or would, in the absence of s. 251(1), be) the fiscal year" = true ∧
    x.premise "neither subpara. (i) nor subpara. (ii) applies" = true ∧
    x.defeats "251(1)" = false ∧
    x.performed "Annual return filing deadline (general 3-month rule): every registrant whose reporting period is (or would, in the absence of s. 251(1), be) the fiscal year and to whom neither s. 238(1)(a)(i) nor (ii) applies shall file a return with the Minister within 3 months after the end of the year." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_238_1A_iii, and_assoc]

end rule_RF_238_1A_iii

namespace rule_RF_238_1B

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_238_1B.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_238_1B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "every registrant in any non-annual case" = true ∧
    x.premise "case other than s. 238(1)(a)" = true ∧
    x.performed "Periodic return filing deadline (1-month rule): in every case other than s. 238(1)(a), every registrant shall file a return with the Minister for each reporting period within 1 month after the end of the reporting period." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_238_1B, and_assoc]

end rule_RF_238_1B

namespace rule_RF_238_2

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_238_2.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_238_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "every person who is not a registrant" = true ∧
    x.premise "person is not a registrant and has remittable net tax for the reporting period" = true ∧
    x.performed "Non-registrant return filing: every person who is not a registrant shall file a return with the Minister for each reporting period for which net tax is remittable by the person within 1 month after the end of the reporting period." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_238_2, and_assoc]

end rule_RF_238_2

namespace rule_RF_238_2_1

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_238_2_1.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_238_2_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a selected listed financial institution with monthly or quarterly reporting periods" = true ∧
    x.premise "SLFI's reporting period is a fiscal month or fiscal quarter" = true ∧
    x.performed "SLFI interim and final returns: despite s. 238(1)(b) and s. 238(2), if a selected listed financial institution's reporting period is a fiscal month or fiscal quarter, it shall (a) file an interim return with the Minister within 1 month after the end of the period, and (b) file a final return with the Minister within 6 months after the end of the fiscal year in which the period ends." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_238_2_1, and_assoc]

end rule_RF_238_2_1

namespace rule_RF_238_3A

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_238_3A.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_238_3A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a non-resident supplier of taxable admissions in Canada" = true ∧
    x.premise "non-resident person makes a taxable supply in Canada of an admission to a place of amusement, seminar, activity, or event in the reporting period" = true ∧
    x.performed "Non-resident admissions supplier accelerated return filing: notwithstanding s. 238(1), where in a reporting period a non-resident person makes a taxable supply in Canada of an admission in respect of a place of amusement, seminar, activity, or event, the person shall file a return with the Minister on or before the earlier of (i) the s. 238(1) return due date and (ii) the day the person, or one or more employees of the person who are involved in the commercial activity in which the supply was made, leaves Canada." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_238_3A, and_assoc]

end rule_RF_238_3A

namespace rule_RF_238_3B

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_238_3B.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_238_3B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a non-resident supplier of taxable admissions in Canada" = true ∧
    x.premise "non-resident person makes a taxable supply in Canada of an admission to a place of amusement, seminar, activity, or event in the reporting period" = true ∧
    x.performed "Non-resident admissions supplier accelerated gross tax remittance: notwithstanding s. 238(1), where s. 238(3) applies, the non-resident person shall, on or before the earlier day under s. 238(3)(a), remit all amounts that became collectible, and all other amounts collected by the person, in the period as or on account of tax under Division II (gross tax collected/collectible, not net tax)." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_238_3B, and_assoc]

end rule_RF_238_3B

namespace rule_RF_238_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_238_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "every person filing a Subdivision C return" = true ∧
    x.performed "Return form, information, and manner: every return under Subdivision C of Division V shall be made in prescribed form containing prescribed information and filed in prescribed manner (bilingual divergence: FR omits 'under this Subdivision' — 'La déclaration doit être produite' — and uses 'déterminés par le ministre' rather than 'prescrit')." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_238_4, and_assoc]

end rule_RF_238_4

namespace rule_RF_240_1

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_240_1.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_240_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "every person making a taxable supply in Canada in a commercial activity" = true ∧
    x.premise "makes a taxable supply in Canada in the course of a commercial activity engaged in by the person in Canada" = true ∧
    x.premise "exceptions: (a) small supplier, (b) only commercial activity is non-business sale of real property, (c) non-resident not carrying on business in Canada" = true ∧
    x.performed "Mandatory registration: every person who makes a taxable supply in Canada in the course of a commercial activity engaged in by the person in Canada is required to be registered for Part IX, EXCEPT where (a) the person is a small supplier, (b) the person's only commercial activity is making supplies of real property by way of sale otherwise than in the course of a business, or (c) the person is a non-resident who does not carry on any business in Canada." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_240_1, and_assoc]

end rule_RF_240_1

namespace rule_RF_240_1_1

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_240_1_1.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_240_1_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "every small supplier carrying on a taxi business" = true ∧
    x.premise "person is a small supplier carrying on a taxi business" = true ∧
    x.performed "Mandatory taxi business registration: notwithstanding s. 240(1), every small supplier who carries on a taxi business is required to be registered for Part IX in respect of that business." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_240_1_1, and_assoc]

end rule_RF_240_1_1

namespace rule_RF_240_1_2

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_240_1_2.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_240_1_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "every prescribed selected listed financial institution" = true ∧
    x.premise "selected listed financial institution is prescribed" = true ∧
    x.performed "Mandatory registration of prescribed SLFIs: every selected listed financial institution that is prescribed is required to be registered for Part IX (SLFI regulations are outside this block)." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_240_1_2, and_assoc]

end rule_RF_240_1_2

namespace rule_RF_240_1_3A

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_240_1_3A.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_240_1_3A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a prescribed group of selected listed financial institutions" = true ∧
    x.premise "group of selected listed financial institutions is prescribed" = true ∧
    x.performed "Mandatory registration of prescribed SLFI group: a prescribed group of selected listed financial institutions is required to be registered for Part IX." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_240_1_3A, and_assoc]

end rule_RF_240_1_3A

namespace rule_RF_240_1_3B

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_240_1_3B.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_240_1_3B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person prescribed in respect of a prescribed SLFI group" = true ∧
    x.premise "person is prescribed in respect of a prescribed SLFI group" = true ∧
    x.performed "Application duty for prescribed SLFI group: a person prescribed in respect of a prescribed group of selected listed financial institutions must apply to the Minister for registration of the group before the prescribed day." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_240_1_3B, and_assoc]

end rule_RF_240_1_3B

namespace rule_RF_240_1_3C

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_240_1_3C x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "SLFI group members deemed registrants: for a prescribed group of selected listed financial institutions under s. 240(1.3), each member of the group is deemed to be a registrant for Part IX." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_240_1_3C, and_assoc]

end rule_RF_240_1_3C

namespace rule_RF_240_1_3D

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_240_1_3D x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "each member of a prescribed SLFI group" = true ∧
    x.candidate "No separate registration for SLFI group members: despite ss. 240(1)–(1.2), each member of a prescribed group of selected listed financial institutions is not required to be separately registered." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_240_1_3D, and_assoc]

end rule_RF_240_1_3D

namespace rule_RF_240_1_4A

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_240_1_4A.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_240_1_4A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the applicant for an existing SLFI group required to be registered" = true ∧
    x.premise "SLFI becomes a member of an existing group required to be registered for Part IX" = true ∧
    x.performed "Listing new SLFI group member on group application: if an SLFI becomes, on a particular day, a member of an existing group that is required to be registered for Part IX, the application for registration of the group under s. 240(1.3)(b) must list the financial institution as a member of the group." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_240_1_4A, and_assoc]

end rule_RF_240_1_4A

namespace rule_RF_240_1_4B

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_240_1_4B.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_240_1_4B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the new SLFI member or the person prescribed in respect of the registered group" = true ∧
    x.premise "SLFI becomes a member of an existing group registered under Subdivision D" = true ∧
    x.performed "30-day application to add new SLFI member to registered group: if an SLFI becomes, on a particular day, a member of an existing group already registered under Subdivision D, the financial institution or the person prescribed for s. 240(1.3)(b) must apply to the Minister before the day that is 30 days after the particular day to add the financial institution to the group registration." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_240_1_4B, and_assoc]

end rule_RF_240_1_4B

namespace rule_RF_240_1_4C

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_240_1_4C.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_240_1_4C x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "SLFI becomes a member of an existing group required to be registered or registered under Subdivision D" = true ∧
    x.candidate "New SLFI group member deemed registrant: an SLFI joining an existing group that is required to be registered or is registered under Subdivision D on a particular day is deemed to be a registrant for Part IX as of that particular day." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_240_1_4C, and_assoc]

end rule_RF_240_1_4C

namespace rule_RF_240_1_4D

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_240_1_4D.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_240_1_4D x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a new SLFI group member" = true ∧
    x.premise "SLFI becomes a member of an existing group required to be registered or registered under Subdivision D" = true ∧
    x.candidate "No separate registration for new SLFI group member: despite ss. 240(1)–(1.2), an SLFI joining an existing group that is required to be registered or is registered under Subdivision D is not required to be separately registered as of the joining day." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_240_1_4D, and_assoc]

end rule_RF_240_1_4D

namespace rule_RF_240_1_5

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_240_1_5.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_240_1_5 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person required under s. 211.22 to register" = true ∧
    x.premise "person is required under s. 211.22 to be registered under Subdivision D" = true ∧
    x.performed "Section 211.22 mandatory registration: despite s. 240(1), every person required under s. 211.22 (outside this block) to be registered under Subdivision D is required to be registered for Part IX." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_240_1_5, and_assoc]

end rule_RF_240_1_5

namespace rule_RF_240_2

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_240_2.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_240_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "every person entering Canada to make taxable supplies of admissions" = true ∧
    x.premise "enters Canada for the purpose of making taxable supplies of admissions in respect of a place of amusement, seminar, activity, or event" = true ∧
    x.premise "carve-out: other than a person registered under Subdivision E of Division II" = true ∧
    x.premise "must apply to the Minister before making any such supply" = true ∧
    x.performed "Non-resident performers / admissions registration: every person (other than a person registered under Subdivision E of Division II) that enters Canada for the purpose of making taxable supplies of admissions in respect of a place of amusement, seminar, activity, or event is required to be registered for Part IX and shall apply to the Minister BEFORE making any such supply. Bilingual gap note: 'admission' has no English s. 123(1) definition; French s. 123(1) defines 'droit d’entrée' (right of access to, entry to, or attendance at the place, seminar, activity, or event), not separately encoded." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_240_2, and_assoc]

end rule_RF_240_2

namespace rule_RF_240_2_1

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_240_2_1.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_240_2_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person required to register under s. 240(1)-(1.2) or (1.5)" = true ∧
    x.premise "person is required under any of ss. 240(1) to (1.2) and (1.5) to be registered" = true ∧
    x.performed "30-day registration application deadline: a person required under ss. 240(1)–(1.2) or (1.5) to be registered must apply to the Minister before the day that is 30 days after (a) for a taxi business under (1.1), the day of the first taxable supply in Canada in that business, (a.1) for a prescribed SLFI under (1.2), the prescribed day, (a.2) for a s. 211.22 supplier under (1.5), the first day registration is required under s. 211.22, and (b) in any other case, the day the person first makes a taxable supply in Canada otherwise than as a small supplier in the course of a commercial activity in Canada." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_240_2_1, and_assoc]

end rule_RF_240_2_1

namespace rule_RF_240_3

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_240_3.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_240_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an eligible person not required to be registered" = true ∧
    x.premise "not required to be registered under s. 240(1), (1.1), (1.2), (1.5), (2), or (4), and not required to be included in, or added to, the registration of a group under (1.3) or (1.4)" = true ∧
    x.premise "satisfies ANY ONE of the following six alternative limbs (a) to (f):" = true ∧
    x.premise "(a) engaged in a commercial activity in Canada" = true ∧
    x.premise "(b) non-resident who in the ordinary course of carrying on business outside Canada (i) regularly solicits orders for TPP export/delivery to Canada, or (ii) agreed to supply Canadian-performed services or IPP to be used in Canada or relating to real property situated in Canada, TPP ordinarily situated in Canada, or services to be performed in Canada" = true ∧
    x.premise "(c) listed financial institution resident in Canada" = true ∧
    x.premise "(d) Canadian-resident (i) corporation, partnership, or trust owning s. 186(0.1) units or holding indebtedness of a s. 186 operating corporation, or (ii) corporation acquiring/proposing to acquire all or substantially all full-voting shares of a corporation all or substantially all of whose property is for exclusive commercial activities" = true ∧
    x.premise "(e) recipient of a s. 167.11(1) qualifying supply, or of a supply that would be a qualifying supply if the recipient were a registrant, who files a s. 167.11(2) election before the s. 167.11(7)(a) day" = true ∧
    x.premise "(f) a corporation that would be a temporary member (s. 156(1)) in the absence of paragraph (a) of that definition" = true ∧
    x.defeats "paragraph (a) of the definition temporary member in subsection 156(1)" = false ∧
    x.invoked "Voluntary registration: an application for Part IX registration may be made to the Minister by any person not required to be registered under ss. 240(1), (1.1), (1.2), (1.5), (2), or (4) and not required to be included in, or added to, the registration of a group under (1.3) or (1.4) who satisfies any of paras. (a)–(f): (a) engaged in a commercial activity in Canada; (b) non-resident who in the ordinary course of carrying on business outside Canada (i) regularly solicits orders for export/delivery of TPP to Canada or (ii) has entered into an agreement to supply services to be performed in Canada or IPP to be used in Canada or relating to real property situated in Canada, TPP ordinarily situated in Canada, or services to be performed in Canada; (c) listed financial institution resident in Canada; (d) resident in Canada (s. 132 outside this block) that (i) is a corporation, partnership, or trust owning units (s. 186(0.1)) or holding indebtedness of a s. 186 operating corporation, or (ii) is a corporation acquiring or proposing to acquire all or substantially all full-voting-right shares of another corporation whose property is all or substantially all last manufactured/produced/acquired/imported for exclusive commercial-activity use; (e) recipient of a qualifying supply (s. 167.11(1)), OR of a supply that would be a qualifying supply if the recipient were a registrant, who files a s. 167.11(2) election before the particular day in s. 167.11(7)(a) (FR: 'avant le dernier en date des jours visés à l’alinéa 167.11(7)a)'); or (f) a corporation that would be a temporary member (s. 156(1)) in the absence of para. (a) of that definition (FR: 'elle est une personne morale qui serait un membre temporaire'). Sections 132, 156, 167.11, and 186 are outside this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_240_3, and_assoc]

end rule_RF_240_3

namespace rule_RF_240_3_1

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_240_3_1.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_240_3_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "small supplier carrying on a taxi business files a prescribed request to extend registration to all Canadian commercial activities" = true ∧
    x.invoked "Extended registration for small-supplier taxi business: where a small supplier carrying on a taxi business files a prescribed request with the Minister to have its registration apply to all commercial activities engaged in by the person in Canada, the Minister may approve the request and shall notify the person in writing of the effective date (bilingual note: EN grants explicit discretion 'may approve', while FR frames the request as the supplier's 'peut demander ... Sur approbation de la demande')." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_240_3_1, and_assoc]

end rule_RF_240_3_1

namespace rule_RF_240_4A

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_240_4A.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_240_4A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "person is not a small supplier (applies whether or not resident in Canada)" = true ∧
    x.premise "in Canada, solicits orders for the supply by the person of, or offers to supply, s. 143.1 prescribed property to be sent by mail or courier to a Canadian address (via employee, agent, or Canadian-directed advertising)" = true ∧
    x.candidate "Prescribed mail/courier suppliers deemed carrying on business in Canada: every person (other than a small supplier), whether or not resident in Canada, who in Canada — whether through an employee or agent or by means of advertising directed at the Canadian market (bilingual divergence: EN 'whether through ... or by means of' can read as illustrative while FR 'par l’intermédiaire d’un salarié ou d’un mandataire ou au moyen d’une publicité' is limitative) — solicits orders for the supply by the person of, or offers to supply, s. 143.1 prescribed property to be sent by mail or courier to a Canadian address is deemed for Part IX to be carrying on business in Canada (s. 143.1 is outside this block)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_240_4A, and_assoc]

end rule_RF_240_4A

namespace rule_RF_240_4B

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_240_4B.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_240_4B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a non-small-supplier soliciting s. 143.1 prescribed mail/courier property in Canada" = true ∧
    x.premise "person is not a small supplier" = true ∧
    x.premise "in Canada, solicits orders for the supply by the person of, or offers to supply, s. 143.1 prescribed property to be sent by mail or courier to a Canadian address" = true ∧
    x.performed "Mandatory registration for prescribed mail/courier suppliers: every person (other than a small supplier), whether or not resident in Canada, who in Canada (via employee, agent, or Canadian-directed advertising) solicits orders for the supply by the person of, or offers to supply, s. 143.1 prescribed property to be sent by mail or courier to a Canadian address is required to be registered for Part IX." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_240_4B, and_assoc]

end rule_RF_240_4B

namespace rule_RF_240_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_240_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "every registration applicant" = true ∧
    x.performed "Registration application form and manner: an application for registration, or to be added to a group registration, is to be filed with the Minister in prescribed manner and made in prescribed form containing prescribed information." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_240_5, and_assoc]

end rule_RF_240_5

namespace rule_RF_240_6

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_240_6.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_240_6 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a non-resident without a Canadian permanent establishment who applies or is required to be registered" = true ∧
    x.premise "(a) not resident in Canada (or would not be resident but for s. 132(2))" = true ∧
    x.premise "(b) no permanent establishment in Canada (or would not have one but for para. (b) of s. 123(1) 'permanent establishment')" = true ∧
    x.premise "(c) applies or is required to be registered for Part IX" = true ∧
    x.defeats "subsection 132(2)" = false ∧
    x.defeats "123(1)" = false ∧
    x.performed "Security requirement for non-residents without permanent establishment: every person who (a) is not resident in Canada (or would not be resident but for s. 132(2)), (b) does not have a permanent establishment in Canada (or would not have one but for para. (b) of s. 123(1) 'permanent establishment'), and (c) applies or is required to be registered for Part IX (FR: 'tenu d’être un inscrit') shall give and thereafter maintain security, in an amount and a form satisfactory to the Minister, that the person will pay or remit all Part IX amounts. Section 132 is outside this block." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_240_6, and_assoc]

end rule_RF_240_6

namespace rule_RF_240_7

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_240_7.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_240_7 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "s. 240(6) person fails to give or maintain security in an amount satisfactory to the Minister (FR: fails to comply with s. 240(6))" = true ∧
    x.invoked "Ministerial retention of security shortfall: where a s. 240(6) person fails to give or maintain security in an amount satisfactory to the Minister (bilingual divergence: FR 'ne se conforme pas ou cesse de se conformer au paragraphe (6)' triggers on any s. 240(6) non-compliance including form, and FR (b) omits 'if any'), the Minister may retain as security out of any amount that may be or may become payable under Part IX to the person up to `excess(satisfactorySecurity, securityMaintained)`, and the amount retained is deemed (c) paid at that time by the Minister to the person and (d) given immediately after that time by the person as s. 240(6) security." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_240_7, and_assoc]

end rule_RF_240_7

namespace rule_RF_241_1A

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_241_1A.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_241_1A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "person applies to the Minister for registration" = true ∧
    x.invoked "Registration by Minister: the Minister may register any person who applies to the Minister for registration." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_241_1A, and_assoc]

end rule_RF_241_1A

namespace rule_RF_241_1B

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_241_1B.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_241_1B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "person applies to the Minister for registration" = true ∧
    x.premise "the Minister registers the person" = true ∧
    x.performed "Registration number assignment and notice: upon registering a person who applied to the Minister for registration, the Minister must assign a registration number to the person and notify the person in writing of the registration number and the effective date of the registration." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_241_1B, and_assoc]

end rule_RF_241_1B

namespace rule_RF_241_1_1

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_241_1_1.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_241_1_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "person applies to register a group of SLFIs prescribed for s. 240(1.3)" = true ∧
    x.invoked "SLFI group registration power and notice: if a person applies to register a prescribed s. 240(1.3) SLFI group, the Minister may register the group and, upon doing so, must assign a group registration number and notify in writing the prescribed s. 240(1.3)(b) person and each financial institution listed on the application of the registration number and effective date." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_241_1_1, and_assoc]

end rule_RF_241_1_1

namespace rule_RF_241_1_1B

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_241_1_1B.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_241_1_1B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Minister registers an SLFI group under s. 241(1.1) and a group member was registered under Subdivision D on the day before the effective date" = true ∧
    x.candidate "Automatic cancellation of prior individual registrations on SLFI group registration: upon registration of an SLFI group under s. 241(1.1), for each member of the group registered under Subdivision D on the day preceding the effective date, that individual registration is cancelled by operation of law as of the effective date of the group registration." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_241_1_1B, and_assoc]

end rule_RF_241_1_1B

namespace rule_RF_241_1_1C

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_241_1_1C.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_241_1_1C x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Minister registers an SLFI group under s. 241(1.1)" = true ∧
    x.candidate "SLFI group members deemed registered under group number: upon group registration under s. 241(1.1), each member of the group is deemed, for Part IX other than s. 242, (1) to be registered under Subdivision D as of the effective date and (2) to have a registration number that is the same as the group's registration number." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_241_1_1C, and_assoc]

end rule_RF_241_1_1C

namespace rule_RF_241_1_2

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_241_1_2.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_241_1_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "application is made under s. 240(1.4)(b) to add an SLFI to a group registration" = true ∧
    x.invoked "Addition of new SLFI member to group registration: on application under s. 240(1.4)(b), the Minister may add the SLFI to the group registration and, upon doing so, must notify in writing the prescribed s. 240(1.3)(b) person and the financial institution of the effective date of the addition." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_241_1_2, and_assoc]

end rule_RF_241_1_2

namespace rule_RF_241_1_2B

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_241_1_2B.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_241_1_2B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Minister adds an SLFI to a group registration under s. 241(1.2) and the SLFI was registered under Subdivision D on the day before the effective date" = true ∧
    x.candidate "Automatic cancellation of added SLFI's prior registration: upon adding an SLFI to a group registration under s. 241(1.2), if the financial institution was registered under Subdivision D on the day preceding the effective date, that individual registration is cancelled by operation of law as of the effective date." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_241_1_2B, and_assoc]

end rule_RF_241_1_2B

namespace rule_RF_241_1_2C

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_241_1_2C.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_241_1_2C x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Minister adds an SLFI to a group registration under s. 241(1.2)" = true ∧
    x.candidate "Added SLFI member deemed registered under group number: upon addition under s. 241(1.2), the financial institution is deemed, for Part IX other than s. 242, (1) to be registered under Subdivision D as of the effective date and (2) to have a registration number that is the same as the group's registration number." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_241_1_2C, and_assoc]

end rule_RF_241_1_2C

namespace rule_RF_241_1_3

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_241_1_3.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_241_1_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "Minister has reason to believe a person not registered under Subdivision D is required to be registered for Part IX and has failed to apply as and when required" = true ∧
    x.invoked "Notice of intent to register: if the Minister has reason to believe an unregistered person is required to be registered for Part IX and has failed to apply as and when required, the Minister may send a written “notice of intent” proposing to register the person under s. 241(1.5)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_241_1_3, and_assoc]

end rule_RF_241_1_3

namespace rule_RF_241_1_4

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_241_1_4.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_241_1_4 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person receiving a notice of intent" = true ∧
    x.premise "person receives a notice of intent sent by the Minister under s. 241(1.3)" = true ∧
    x.performed "Response to notice of intent: upon receipt of a notice of intent, the person shall either apply for registration under Subdivision D or establish to the Minister's satisfaction that the person is not required to be registered for Part IX." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_241_1_4, and_assoc]

end rule_RF_241_1_4

namespace rule_RF_241_1_5

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_241_1_5.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_241_1_5 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "more than 60 days elapsed since notice of intent was sent (FR: 'au terme de la période de 60 jours')" = true ∧
    x.premise "person has not applied and Minister is not satisfied registration is not required" = true ∧
    x.premise "effective date cannot be earlier than 60 days after notice was sent" = true ∧
    x.invoked "Unilateral registration by Minister after 60 days: if, after 60 days after sending a notice of intent (bilingual boundary note: EN 'after 60 days after the particular day' vs FR 'au terme de la période de 60 jours'), the person has not applied and the Minister is not satisfied the person is not required to be registered, the Minister may register the person, assign a registration number, and notify the person in writing of the number and effective date (which effective date is not to be earlier than 60 days after the notice was sent)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_241_1_5, and_assoc]

end rule_RF_241_1_5

namespace rule_RF_241_2

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_241_2.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_241_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "on effective date of s. 241(1) registration or s. 242(2.1) variation, person is a small supplier carrying on a taxi business and no s. 240(3.1) approval takes effect that day" = true ∧
    x.premise "bilingual 1-day divergence on period end: EN 'the first day thereafter that the person ceases to be a small supplier' vs FR 'du lendemain du jour où il cesse d’être un petit fournisseur'" = true ∧
    x.defeats "241(1)" = false ∧
    x.defeats "242(2.1)" = false ∧
    x.candidate "Scope limit on small-supplier taxi business registration: where on the effective date of registration under s. 241(1) or variation under s. 242(2.1) a person is a small supplier carrying on a taxi business without a s. 240(3.1) approval taking effect that day, the registration does NOT apply to any other commercial activity in Canada throughout the period commencing on that day and ending on the earlier of (1) EN: 'the first day thereafter that the person ceases to be a small supplier' / FR divergence (+1 day): 'du lendemain du jour où il cesse d’être un petit fournisseur' (the day after ceasing), and (2) the effective date specified in a s. 240(3.1) notice." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_241_2, and_assoc]

end rule_RF_241_2

namespace rule_RF_242_1

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_242_1.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_242_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "Minister gives the registered person reasonable written notice" = true ∧
    x.premise "Minister is satisfied that registration is not required for Part IX" = true ∧
    x.invoked "Ministerial cancellation of registration: the Minister may, after giving reasonable written notice to a registered person, cancel the registration if satisfied that registration is not required for Part IX." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_242_1, and_assoc]

end rule_RF_242_1

namespace rule_RF_242_1_1

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_242_1_1.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_242_1_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "Minister gives reasonable written notice to each group member and the prescribed s. 240(1.3)(b) person" = true ∧
    x.premise "Minister is satisfied that group registration is not required for Part IX" = true ∧
    x.invoked "Discretionary cancellation of SLFI group registration: the Minister may, after giving reasonable written notice to each group member and the prescribed s. 240(1.3)(b) person, cancel the group registration if satisfied it is not required for Part IX." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_242_1_1, and_assoc]

end rule_RF_242_1_1

namespace rule_RF_242_1_2

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_242_1_2.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_242_1_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "prescribed circumstances apply" = true ∧
    x.performed "Mandatory cancellation of SLFI group registration: the Minister must cancel the registration of a group in prescribed circumstances." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_242_1_2, and_assoc]

end rule_RF_242_1_2

namespace rule_RF_242_1_3

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_242_1_3.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_242_1_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "Minister gives reasonable written notice to the particular group member and the prescribed s. 240(1.3)(b) person" = true ∧
    x.premise "Minister is satisfied that the particular person is not required to be included in the registration for Part IX" = true ∧
    x.invoked "Discretionary removal from SLFI group registration: the Minister may, after giving reasonable written notice to a group member and the prescribed s. 240(1.3)(b) person, remove that member from the group registration if satisfied it is not required to be included for Part IX." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_242_1_3, and_assoc]

end rule_RF_242_1_3

namespace rule_RF_242_1_4

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_242_1_4.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_242_1_4 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "prescribed circumstances apply" = true ∧
    x.performed "Mandatory removal from SLFI group registration: the Minister must remove a person from the registration of a group in prescribed circumstances." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_242_1_4, and_assoc]

end rule_RF_242_1_4

namespace rule_RF_242_2

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_242_2.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_242_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "person is not carrying on a taxi business and is a small supplier" = true ∧
    x.premise "files prescribed request with Minister AND registered for not less than 1 year ending on the last day of the fiscal year" = true ∧
    x.performed "Small supplier request for cancellation: the Minister shall cancel the registration of a person not carrying on a taxi business, effective the day after the last day of a fiscal year (EN: 'effective after the last day of a fiscal year'; FR resolves exact day as 'prend effet le lendemain du dernier jour de son exercice' and frames it as the supplier's entitlement 'a droit à l’annulation'), where (a) the person is a small supplier and files a prescribed request with the Minister, and (b) the person has been registered for at least 1 year ending on that day." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_242_2, and_assoc]

end rule_RF_242_2

namespace rule_RF_242_2_1

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_242_2_1.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_242_2_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "small supplier carrying on a taxi business files a prescribed request to vary registration to taxi business only" = true ∧
    x.premise "effective on first day of a fiscal year at least 1 year after registration last became applicable to all Canadian commercial activities" = true ∧
    x.performed "Taxi small supplier request for variation: where a small supplier carrying on a taxi business files a prescribed request to vary its registration to apply only to the taxi business, the Minister shall vary it effective on the first day of a fiscal year that is at least 1 year after registration last became applicable to all commercial activities engaged in by the person in Canada." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_242_2_1, and_assoc]

end rule_RF_242_2_1

namespace rule_RF_242_2_2

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_242_2_2.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_242_2_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "s. 178.2(3) direct-seller approval is in effect at that time" = true ∧
    x.premise "independent sales contractor (s. 178.1) would be a small supplier had the approval been in effect at all times before that time (FR: 'avant sa prise d’effet')" = true ∧
    x.premise "contractor files a prescribed cancellation request with the Minister" = true ∧
    x.performed "Direct-seller independent sales contractor cancellation: where at any time a s. 178.2(3) direct-seller approval is in effect, an independent sales contractor (s. 178.1) who would be a small supplier had the approval been in effect at all times before that time (bilingual divergence: FR reads 'avant sa prise d’effet' — before the approval took effect — rather than 'before that time') files a prescribed cancellation request, the Minister shall cancel the contractor's registration (ss. 178.1–178.2 are outside this block)." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_242_2_2, and_assoc]

end rule_RF_242_2_2

namespace rule_RF_242_2_3

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_242_2_3.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_242_2_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "s. 178(5) approval in respect of the network seller and each of its sales representatives is in effect at that time" = true ∧
    x.premise "sales representative would be a small supplier had the approval been in effect at all times before that time" = true ∧
    x.premise "sales representative files a prescribed cancellation request with the Minister" = true ∧
    x.performed "Network-seller sales representative cancellation: where at any time a s. 178(5) approval in respect of a network seller (s. 178(1)) and each of its sales representatives (s. 178(1)) is in effect, a sales representative who would be a small supplier had the approval been in effect at all times before that time (FR: 'avant ce moment') files a prescribed cancellation request, the Minister shall cancel the representative's registration (s. 178 is outside this block)." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_242_2_3, and_assoc]

end rule_RF_242_2_3

namespace rule_RF_242_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_242_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.performed "Written notice of cancellation or variation: if the Minister cancels or varies a person's registration, the Minister must notify the person in writing of the cancellation or variation and its effective date." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_242_3, and_assoc]

end rule_RF_242_3

namespace rule_RF_242_4A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_242_4A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.performed "Notice of group registration cancellation: if the Minister cancels a group registration (under s. 242(1.1) or (1.2)), the Minister must notify in writing each group member and the prescribed s. 240(1.3)(b) person of the cancellation and its effective date." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_242_4A, and_assoc]

end rule_RF_242_4A

namespace rule_RF_242_4B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_242_4B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Deemed deregistration on group cancellation: if the Minister cancels a group registration (under s. 242(1.1) or (1.2)), each member of the group is deemed for Part IX to no longer be registered under Subdivision D as of the effective date of the cancellation." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_242_4B, and_assoc]

end rule_RF_242_4B

namespace rule_RF_242_5A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_242_5A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.performed "Notice of removal from group registration: if the Minister removes a particular person from a group registration (under s. 242(1.3) or (1.4)), the Minister must notify in writing that person and the prescribed s. 240(1.3)(b) person of the removal and its effective date." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_242_5A, and_assoc]

end rule_RF_242_5A

namespace rule_RF_242_5B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_242_5B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Deemed deregistration on removal from group: if the Minister removes a particular person from a group registration (under s. 242(1.3) or (1.4)), that person is deemed for Part IX to no longer be registered under Subdivision D as of the effective date of the removal." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_242_5B, and_assoc]

end rule_RF_242_5B

namespace rule_RF_245_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_245_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "251(1)" = false ∧
    x.defeats "251(2)" = false ∧
    x.candidate "Reporting period of non-registrant: subject to s. 251, the reporting period of a person who is not a registrant is a calendar month." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_245_1, and_assoc]

end rule_RF_245_1

namespace rule_RF_245_2

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_245_2.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_245_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "(a) fiscal year: active s. 248 election, continuing eligible annual filer, charity with no s. 246/247 election, or s. 149(1)(a)(i)-(x) LFI with no s. 246/247 election" = true ∧
    x.premise "(b) fiscal month: threshold amount > $6,000,000 (non-charity, non-149(1)(a)(i)-(x) LFI), continuing monthly filer with no s. 247/248 election, or active s. 246 election" = true ∧
    x.premise "(c) fiscal quarter: all other cases" = true ∧
    x.defeats "248(3)" = false ∧
    x.defeats "251(1)" = false ∧
    x.defeats "251(2)" = false ∧
    x.defeats "sections 265 to 267 and 322.1" = false ∧
    x.candidate "Reporting period of registrant: subject to s. 248(3), s. 251, ss. 265–267 (bankruptcy/receivership/estates), and s. 322.1 (outside this block), a registrant's reporting period at a particular time in a fiscal year is: (a) the fiscal year if (i) a s. 248 election is effective, (ii) no s. 246/247 election is effective, a s. 248 election would be effective if made at year-start, and the last reporting period was a fiscal year (except for s. 251(1)/265–267 separate stub periods), (iii) the registrant is a charity with no s. 246/247 election, or (iv) the registrant is a s. 149(1)(a)(i)–(x) listed financial institution with no s. 246/247 election; (b) the fiscal month if (i) threshold amount for the fiscal year or fiscal quarter exceeds $6,000,000 and registrant is neither a s. 149(1)(a)(i)–(x) LFI nor a charity, (ii) last reporting period was a fiscal month with no s. 247/248 election, or (iii) a s. 246 election is effective; and (c) the fiscal quarter in all other cases. Note: (a)(iv) and (b)(ii) can overlap for an LFI that has just revoked a s. 246 election, with no statutory priority rule." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_245_2, and_assoc]

end rule_RF_245_2

namespace rule_RF_246_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_246_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "any person" = true ∧
    x.invoked "Election for fiscal months: any person may elect to have reporting periods that are fiscal months, taking effect (a) on the first day of a fiscal year if a registrant, or (b) on the day the person becomes a registrant." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_246_1, and_assoc]

end rule_RF_246_1

namespace rule_RF_246_2

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_246_2.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_246_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person whose s. 248 annual election ceased mid-year under s. 248(2)(b)" = true ∧
    x.premise "person made a s. 248 election that ceases to have effect at the beginning of a fiscal quarter under s. 248(2)(b)" = true ∧
    x.invoked "Mid-year election for fiscal months: where a person's s. 248 annual election ceases at the beginning of a fiscal quarter specified in s. 248(2)(b), the person may elect fiscal months effective on the first day of that fiscal quarter." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_246_2, and_assoc]

end rule_RF_246_2

namespace rule_RF_246_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_246_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Duration of fiscal-month election: a s. 246 election remains in effect until the earlier of (a) the beginning of the day a s. 247 or s. 248 election takes effect, and (b) the day a s. 246(4) revocation becomes effective." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_246_3, and_assoc]

end rule_RF_246_3

namespace rule_RF_246_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_246_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a listed financial institution" = true ∧
    x.invoked "Revocation of fiscal-month election by LFI: a listed financial institution that elected under s. 246 may revoke the election, effective on the first day of a fiscal year, by filing a prescribed notice of revocation with the Minister not later than the effective date (or any later day the Minister allows)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_246_4, and_assoc]

end rule_RF_246_4

namespace rule_RF_247_1

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_247_1.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_247_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a charity or a person with threshold amount <= $6,000,000" = true ∧
    x.premise "charity on first day of fiscal year OR s. 249(1) threshold amount for the fiscal year <= $6,000,000" = true ∧
    x.invoked "Election for fiscal quarters: a person that is a charity on the first day of a fiscal year or whose s. 249(1) threshold amount for a fiscal year does not exceed $6,000,000 may elect fiscal-quarter reporting periods, effective (a) on the first day of that fiscal year if a registrant that day, or (b) on the day in that fiscal year the person becomes a registrant." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_247_1, and_assoc]

end rule_RF_247_1

namespace rule_RF_247_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_247_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Duration of fiscal-quarter election: a s. 247 election remains in effect until the earliest of (a) the beginning of the day a s. 246 or s. 248 election takes effect, (b) for a non-charity, the beginning of the first fiscal quarter for which (FR: 'au cours duquel') its s. 249(2) threshold amount exceeds $6,000,000, (c) for a non-charity, the beginning of the first fiscal year for which (FR: 'au cours duquel') its s. 249(1) threshold amount exceeds $6,000,000, and (d) the day a s. 247(3) revocation becomes effective." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_247_2, and_assoc]

end rule_RF_247_2

namespace rule_RF_247_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_247_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a listed financial institution" = true ∧
    x.invoked "Revocation of fiscal-quarter election by LFI: a listed financial institution that elected under s. 247 may revoke the election, effective on the first day of a fiscal year, by filing a prescribed notice of revocation with the Minister not later than the effective date (or any later day the Minister allows)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_247_3, and_assoc]

end rule_RF_247_3

namespace rule_RF_248_1

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_248_1.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_248_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a registrant that is a charity or has threshold amount <= $1,500,000" = true ∧
    x.premise "registrant is a charity on first day of fiscal year OR s. 249(1) threshold amount for the fiscal year <= $1,500,000" = true ∧
    x.invoked "Election for fiscal years: a registrant that is a charity on the first day of a fiscal year or whose s. 249(1) threshold amount for a fiscal year does not exceed $1,500,000 may elect fiscal-year reporting periods, effective on the first day of that fiscal year." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_248_1, and_assoc]

end rule_RF_248_1

namespace rule_RF_248_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_248_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Duration of fiscal-year election: a s. 248 election remains in effect until the earliest of (a) the beginning of the day a s. 246 or s. 247 election takes effect, (b) for a non-charity whose s. 249(2) threshold amount for the second or third fiscal quarter in a fiscal year exceeds $1,500,000, the beginning of the first fiscal quarter for which (FR: 'au cours duquel') it exceeds $1,500,000, and (c) for a non-charity whose s. 249(1) threshold amount for a fiscal year exceeds $1,500,000, the beginning of that fiscal year." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_248_2, and_assoc]

end rule_RF_248_2

namespace rule_RF_248_3

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_248_3.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_248_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "person ceases to have fiscal-year reporting periods effective from the beginning of a non-first fiscal month in a fiscal year" = true ∧
    x.candidate "Deemed stub reporting period on mid-year cessation of annual filing: for Part IX, if a person ceases to have fiscal-year reporting periods effective from the beginning of a fiscal month that is not the first fiscal month in that fiscal year, the period from the first day of that fiscal year until immediately before the beginning of that fiscal month is deemed to be a reporting period of the person." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_248_3, and_assoc]

end rule_RF_248_3

namespace rule_RF_249_1

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_249_1.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_249_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "personBaseYearDayReciprocal = 1 / B where B > 0 is days in the person's base year" = true ∧
    x.premise "associatesAnnualizedTotal = sum over associates (associated under s. 127 at end of each associate's last fiscal year ending with or in the base year) of C_i × (365 / D_i), where C_i is the associate's Canadian taxable-supply consideration that became due or was paid without becoming due in that particular fiscal year and D_i is the number of days in that fiscal year, computed per associate outside Expr" = true ∧
    x.premise "excludes s. 167.1 goodwill, supplies of financial services, sales of real property that is capital property of the person/associate, and supplies included in Part V of Schedule VI" = true ∧
    x.candidate "Annual threshold amount: for ss. 245, 247, and 248 (and referenced by s. 225(4.1)), the threshold amount of a particular person for a fiscal year is the total of (a) `365 × personBaseConsideration × personBaseYearDayReciprocal` (representing `A × (365/B)` where `A` is total consideration — excluding s. 167.1 goodwill, supplies of financial services, sales of real property that is capital property of the person, and supplies included in Schedule VI Part V — for taxable supplies made in Canada by the person that became due or were paid without becoming due in the immediately preceding fiscal year ('base year'), and `personBaseYearDayReciprocal = 1/B` where `B` is the number of days in the base year), plus (b) `associatesAnnualizedTotal`, which is the sum across all associates (associated under s. 127 at the end of each associate's last fiscal year ending with or in the base year) of `Cᵢ × (365/Dᵢ)` computed per associate outside Expr, where `Cᵢ` is the associate's corresponding consideration that became due or was paid without becoming due in that particular fiscal year of the associate (excluding s. 167.1 goodwill, financial services, sales of real property that is capital property of the associate, and Schedule VI Part V supplies) and `Dᵢ` is the number of days in that particular fiscal year of the associate (Expr has no summation or variable division operator). Sections 127 and 167.1 and Schedule VI Part V are outside this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_249_1, and_assoc]

end rule_RF_249_1

namespace rule_RF_249_2

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_249_2.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_249_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "personPrecedingQuarters = consideration for Canadian taxable supplies of the person that became due or was paid without becoming due in preceding fiscal quarters ending in that fiscal year" = true ∧
    x.premise "associatePrecedingQuarters = total across s. 127 associates (at start of particular quarter) of corresponding consideration that became due or was paid without becoming due in associate fiscal quarters ending in that fiscal year before the particular quarter" = true ∧
    x.premise "excludes s. 167.1 goodwill, supplies of financial services, sales of real property that is capital property of the person/associate, and supplies included in Part V of Schedule VI" = true ∧
    x.candidate "Quarterly threshold amount: for ss. 245, 247, and 248, the threshold amount of a particular person for a particular fiscal quarter in a fiscal year is `personPrecedingQuarters + associatePrecedingQuarters`, where (a) `personPrecedingQuarters` is total consideration (excluding s. 167.1 goodwill, supplies of financial services, sales of real property that is capital property of the person, and supplies included in Part V of Schedule VI) for taxable supplies made in Canada by the person that became due to the person in the preceding fiscal quarters ending in that year or that was paid to the person in those preceding fiscal quarters without having become due, and (b) `associatePrecedingQuarters` is the total across all associates (associated under s. 127 at the beginning of the particular quarter) of corresponding consideration that became due or was paid without becoming due in fiscal quarters of the associate ending in that fiscal year before the beginning of the particular fiscal quarter. Sections 127 and 167.1 and Schedule VI Part V are outside this block." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_249_2, and_assoc]

end rule_RF_249_2

namespace rule_RF_250

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_250 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person making a reporting-period election under s. 246, 247, or 248" = true ∧
    x.performed "Reporting-period election form and filing deadlines: an election under s. 246, 247, or 248 shall (a) be in prescribed form with prescribed information, (b) be filed with the Minister in prescribed manner, (c) specify the first fiscal year it applies to, and (d) be filed (FR numbers these three filing deadlines as a) to c) directly): (i) if effective on registration day, at application time (or between application and later effective date), (ii) if under s. 248 when the immediately preceding reporting period is a fiscal quarter, within 3 months after the effective day, and (iii) in all other cases, within 2 months after the effective day." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_250, and_assoc]

end rule_RF_250

namespace rule_RF_251_1

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_251_1.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_251_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "person becomes a registrant on a particular day" = true ∧
    x.candidate "Separate reporting periods on becoming a registrant: for Part IX, where a person becomes a registrant on a particular day, (a) the period from the first day of the calendar month including that day to the day immediately preceding that day, and (b) the period from that day to the last day of the reporting period of the person, otherwise determined under s. 245(2), that includes that day, are each deemed to be a separate reporting period of the person." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_251_1, and_assoc]

end rule_RF_251_1

namespace rule_RF_251_2

abbrev CaseFacts := Findings (EtaRfEnv)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.EtaRegistrationFiling.rule_RF_251_2.etaRfCond.any (evalEtaRfCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.EtaRegistrationFiling.rule_RF_251_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "person ceases to be a registrant on a particular day" = true ∧
    x.candidate "Separate reporting periods on ceasing to be a registrant: for Part IX, where a person ceases to be a registrant on a particular day, (a) the period from the first day of the reporting period of the person, otherwise determined under s. 245(2), that includes that day to the day immediately preceding that day, and (b) the period from that day to the last day of the calendar month including that day, are each deemed to be a separate reporting period of the person." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.EtaRegistrationFiling.rule_RF_251_2, and_assoc]

end rule_RF_251_2

end CaLaw.Semantics.NextOtherEtaRegistrationFiling
