import CaLaw.Rules.EtaRebates

/-!
Exact intermediates for the conditional GST/HST rebate rules in
results/eta-rebates-rules.json. Use dollars and rates as fractions of one.
None represents missing inputs, invalid denominators or undefined quotients.
Eligibility and the legal classification of each source amount are separate.
-/

namespace CaLaw.RebateCalculations
open CaLaw.Rules CaLaw.Rules.EtaRebates

private def zero := Amount.ofInt 0
private def one := Amount.ofInt 1

def quotient (x y : Amount) : Option Amount := do
  guard (x.den != 0 && y.den != 0 && y.num != 0)
  return ⟨x.num * y.den * y.num.sign, x.den * y.num.natAbs⟩

private def sum (xs : List Amount) : Amount := xs.foldl amountAdd zero

private def complete (env : List (String × Amount)) : Expr → Bool
  | .lit q => q.den != 0
  | .var n => (env.filter (fun p => p.1 == n)).length == 1 &&
      (lookupAmount env n).den != 0
  | .rate r e => r.den != 0 && complete env e
  | .add a b | .sub a b | .mul a b | .lesser a b | .greater a b | .excess a b =>
      complete env a && complete env b

/-- Unlike the general evaluator, require a unique binding for every variable. -/
def calculated (r : Rule) (env : List (String × Amount)) : Option Amount := do
  let e ← r.formula
  guard (complete env e)
  return evalExpr env e

/-- Section 253. Supply only applicable rates. Components of mixed tax are
added before computing the fraction. No floor applies to the difference. -/
def annual (rates : List Amount) (deductible reimbursements : Amount) : Option Amount := do
  guard (!rates.isEmpty && rates.all fun r => r.num >= 0)
  let r := sum rates
  let fraction ← quotient r (amountAdd one r)
  calculated rule_ETA_253_1 [("taxFraction", fraction), ("deductibleAmount", deductible),
    ("reimbursements", reimbursements)]

def partner (amount hypotheticalCredit : Amount) : Option Amount :=
  calculated rule_ETA_253_2 [("annualRebate", amount), ("hypotheticalPartnershipCredit", hypotheticalCredit)]

/-- Section 123 basic tax content. Use last consideration or import value
for the ordinary route, entry value for the provincial route. -/
def basicContent (entry : Bool) (gross excluded current initial : Amount)
    (improvements : List Amount) : Option Amount := do
  let ratio ← quotient current (amountAdd initial (sum improvements))
  calculated (if entry then rule_ETA_123_BASIC_B else rule_ETA_123_BASIC_A)
    [("grossContent", gross), ("excludedContent", excluded), ("valueRatio", ratio)]

/-- Section 256.2(6). In the land case the divisor is one. -/
def site (tax fmv : Amount) (siteCount : Nat) : Option Amount := do
  let value ← quotient fmv ⟨siteCount, 1⟩
  calculated rule_ETA_256_2_6 [("landTaxBase", tax), ("siteValue", value)]

inductive RentalRoute where
  | ordinary | buildingSale | cooperative
  deriving DecidableEq

/-- Section 256.2(3)–(5). Floor areas have the same units. For condos use
the unit's own FMV even if the cooperative's tax share uses floor area.
Supply only same-person, same-property transitional amounts. -/
def rental (route : RentalRoute) (single condo before after : Bool)
    (unitArea totalArea : Nat) (gross fmv ordinary extra : Amount)
    (transitions : List Amount) : Option Amount := do
  let share ← if single || (condo && route != .cooperative) then pure one else do
    guard (unitArea > 0 && unitArea ≤ totalArea)
    quotient ⟨unitArea, 1⟩ ⟨totalArea, 1⟩
  let r := match route with
    | .ordinary => rule_ETA_256_2_3
    | .buildingSale => rule_ETA_256_2_4
    | .cooperative => rule_ETA_256_2_5
  calculated r [("federalTax165_1", gross), ("taxShare", share),
    ("unitValue", if single || condo then fmv else amountMul share fmv),
    ("ordinaryEntitlement", ordinary), ("extraEntitlement", extra),
    ("entitledBefore", if before then one else zero), ("entitledAfter", if after then one else zero),
    ("samePersonTransitionRebates", sum transitions)]

/-- The statutory expression is undefined at zero even though its expanded
polynomial would return a number. A signed valuation margin is permitted. -/
def transition (base offset : Amount) (ratePoints : Nat) : Option Amount := do
  let ratio ← quotient offset base
  let adjustment ← quotient ratio ⟨ratePoints, 1⟩
  return amountMul base (amountSub ⟨1, 100⟩ adjustment)

inductive Base where
  | consideration | building (divisor : Nat) | margin (divisor : Nat)

inductive Offset where
  | rental | publicBody | cooperative | noOffset | purchaser | leased

/-- Amounts are kept distinct so a missing offset is never silently zero.
For multi-unit builder margins use the total from all purchasers. For a
single-unit builder or a purchaser use the particular buyer's building price. -/
structure TransitionInputs where
  consideration : Option Amount := none
  buildingPrice : Option Amount := none
  fairMarketValue : Option Amount := none
  federalTax : Option Amount := none
  rentalEntitlement : Option Amount := none
  publicBodyFederalOnly : Option Amount := none
  purchaseEntitlement : Option Amount := none
  leasedEntitlement : Option Amount := none

private def runTransition (x : TransitionInputs) (rate : Nat) (route : Base)
    (offset : Offset) : Option Amount := do
  let base ← match route with
    | .consideration => x.consideration
    | .building d => do pure (amountMul (← x.buildingPrice) ⟨100, d⟩)
    | .margin d => do pure (amountSub (← x.fairMarketValue) (amountMul (← x.buildingPrice) ⟨100, d⟩))
  let b ← match offset with
    | .rental => x.rentalEntitlement
    | .publicBody => x.publicBodyFederalOnly
    | .cooperative => do pure (amountMul ⟨36, 100⟩ (← x.federalTax))
    | .noOffset => some zero
    | .purchaser => x.purchaseEntitlement
    | .leased => x.leasedEntitlement
  transition base b rate

/-- The 42 transitional rules whose recorded formulas defer a variable
quotient. Eligibility is checked separately by the corresponding gate. -/
def transitional (x : TransitionInputs) (id : String) : Option Amount :=
  match id with
  | "ETA-256.3-2" => runTransition x 7 .consideration .rental
  | "ETA-256.3-3" => runTransition x 7 .consideration .publicBody
  | "ETA-256.3-4-I" => runTransition x 7 .consideration .publicBody
  | "ETA-256.3-4-II" => runTransition x 7 .consideration .cooperative
  | "ETA-256.3-4-III" => runTransition x 7 .consideration .noOffset
  | "ETA-256.3-5" => runTransition x 7 .consideration .purchaser
  | "ETA-256.4-1-E-PART" => runTransition x 7 (.building 115) .leased
  | "ETA-256.4-1-F-PART" => runTransition x 7 (.margin 115) .rental
  | "ETA-256.4-1-E-OTHER" => runTransition x 7 (.building 107) .leased
  | "ETA-256.4-1-F-OTHER" => runTransition x 7 (.margin 107) .rental
  | "ETA-256.5-1-F-PART" => runTransition x 7 (.building 115) .leased
  | "ETA-256.6-1-PART" => runTransition x 7 (.margin 115) .rental
  | "ETA-256.5-1-F-OTHER" => runTransition x 7 (.building 107) .leased
  | "ETA-256.6-1-OTHER" => runTransition x 7 (.margin 107) .rental
  | "ETA-256.7-2" => runTransition x 7 .consideration .rental
  | "ETA-256.7-3" => runTransition x 7 .consideration .publicBody
  | "ETA-256.7-4-I" => runTransition x 7 .consideration .publicBody
  | "ETA-256.7-4-II" => runTransition x 7 .consideration .cooperative
  | "ETA-256.7-4-III" => runTransition x 7 .consideration .noOffset
  | "ETA-256.7-5" => runTransition x 7 .consideration .purchaser
  | "ETA-256.71-1-E-PART" => runTransition x 7 (.building 115) .leased
  | "ETA-256.71-1-F-PART" => runTransition x 7 (.margin 115) .rental
  | "ETA-256.71-1-E-OTHER" => runTransition x 7 (.building 107) .leased
  | "ETA-256.71-1-F-OTHER" => runTransition x 7 (.margin 107) .rental
  | "ETA-256.72-1-F-PART" => runTransition x 7 (.building 115) .leased
  | "ETA-256.72-1-F-OTHER" => runTransition x 7 (.building 107) .leased
  | "ETA-256.73-1-PART" => runTransition x 7 (.margin 115) .rental
  | "ETA-256.73-1-OTHER" => runTransition x 7 (.margin 107) .rental
  | "ETA-256.74-2" => runTransition x 6 .consideration .rental
  | "ETA-256.74-3" => runTransition x 6 .consideration .publicBody
  | "ETA-256.74-4-I" => runTransition x 6 .consideration .publicBody
  | "ETA-256.74-4-II" => runTransition x 6 .consideration .cooperative
  | "ETA-256.74-4-III" => runTransition x 6 .consideration .noOffset
  | "ETA-256.74-5" => runTransition x 6 .consideration .purchaser
  | "ETA-256.75-1-E-PART" => runTransition x 6 (.building 114) .leased
  | "ETA-256.75-1-F-PART" => runTransition x 6 (.margin 114) .rental
  | "ETA-256.75-1-E-OTHER" => runTransition x 6 (.building 106) .leased
  | "ETA-256.75-1-F-OTHER" => runTransition x 6 (.margin 106) .rental
  | "ETA-256.76-1-F-PART" => runTransition x 6 (.building 114) .leased
  | "ETA-256.76-1-F-OTHER" => runTransition x 6 (.building 106) .leased
  | "ETA-256.77-1-PART" => runTransition x 6 (.margin 114) .rental
  | "ETA-256.77-1-OTHER" => runTransition x 6 (.margin 106) .rental
  | _ => none

/-- Section 261.01. Count qualifying PRPP contributions by employees of
contributing employers only. Amounts in a row use one common unit. -/
structure Contributions where
  employers : Nat
  employees : Nat
  total : Nat

inductive Plan where
  | registered
  | pooled (lastYear : Contributions) (expectedFirstYear : Option Contributions)

private def pooledRate (x : Contributions) : Option Amount := do
  let included := x.employers + x.employees
  guard (included ≤ x.total)
  let weight ← quotient ⟨included, 1⟩ ⟨x.total, 1⟩
  return amountMul ⟨33,100⟩ weight

def pensionRate : Plan → Option Amount
  | .registered => some ⟨33,100⟩
  | .pooled last expected =>
    if last.employers + last.employees > 0 then pooledRate last
    else match expected with
      | some year => if year.employers > 0 then pooledRate year else none
      | none => some zero

inductive Filing where
  | application (indicated separateClaims : List Amount)
  | election (tenC : List Amount)
  | neither

def pension (plan : Plan) (paragraphA : Amount) (filing : Filing) : Option Amount := do
  let rate ← pensionRate plan
  let h := match filing with
    | .application amounts claims => sum (amounts ++ claims)
    | .election amounts => sum amounts
    | .neither => zero
  calculated rule_ETA_261_01_AMOUNT [("pensionRate", rate), ("eligibleBase", amountAdd paragraphA h)]

structure ProvinceShare where
  rate : Amount
  share : Amount

private def fraction (x : Amount) : Bool :=
  x.den != 0 && amountLe zero x && amountLe x one

def provincialPension (selectedThroughout : Bool) (pensionAmount federalRate : Amount)
    (provinces : List ProvinceShare) : Option Amount := do
  if !selectedThroughout then return zero
  guard (pensionAmount.den != 0 && federalRate.num > 0 && federalRate.den != 0)
  let amounts ← provinces.mapM fun p => do
    guard (fraction p.share && fraction p.rate)
    let ratio ← quotient p.rate federalRate
    return amountMul (amountMul pensionAmount p.share) ratio
  return sum amounts

/-- Use the preceding year's contributions, falling back to membership. -/
def allocation (pooled : Bool) (prior : Contributions)
    (employer employee active totalActive : Nat) : Option Amount := do
  guard (employer ≤ prior.employers && active ≤ totalActive)
  if prior.employers == 0 then
    if totalActive == 0 then return zero
    return ⟨active, totalActive⟩
  let numerator := employer + (if pooled && employer > 0 then employee else 0)
  let denominator := if pooled then prior.total else prior.employers
  guard (numerator ≤ denominator && denominator > 0)
  return ⟨numerator, denominator⟩

inductive Deduction where
  | commercial (elected : Amount)
  | shared (elected allocationShare : Amount)
  | mixed (elected allocationShare recovery : Amount)
  | nonqualifying (allocationShare recovery : Amount)

def employerDeduction (pensionAmount provincial : Amount) (kind : Deduction) : Option Amount := do
  let (r, elected, weight, recovery) := match kind with
    | .commercial e => (rule_ETA_261_01_5, e, one, one)
    | .shared e a => (rule_ETA_261_01_6_A, e, a, one)
    | .mixed e a t => (rule_ETA_261_01_6_B, e, a, t)
    | .nonqualifying a t => (rule_ETA_261_01_9, one, a, t)
  guard (fraction elected && fraction weight && fraction recovery)
  calculated r [("pensionAmount", pensionAmount), ("provincialPension", provincial),
    ("electedShare", elected), ("allocationShare", weight), ("recoveryRate", recovery)]

inductive Province where
  | ontario | novaScotia | newBrunswick | pei | newfoundlandLabrador | other
inductive Body where
  | nonselectedCharityOrNonprofit | hospital | school | university | publicCollege
  | municipality | facilityOperatorOrExternalSupplier | other

/-- Section 259. Residence and applicability of paragraph (f) are inputs.
Absent prescribed entries fall back to the statutory rate. -/
def provincialRate (p : Province) (b : Body) (overrideApplies : Bool) : Amount :=
  let ordinary : Amount := match p, b with
    | _, .nonselectedCharityOrNonprofit => ⟨50,100⟩
    | .novaScotia, .hospital => ⟨83,100⟩
    | .novaScotia, .school => ⟨68,100⟩
    | .novaScotia, .university | .novaScotia, .publicCollege => ⟨67,100⟩
    | .novaScotia, .municipality | .newBrunswick, .municipality => ⟨5714,10000⟩
    | _, _ => zero
  if !overrideApplies then ordinary else
    match p, b with
    | .ontario, .nonselectedCharityOrNonprofit => ⟨82,100⟩
    | .ontario, .hospital | .ontario, .facilityOperatorOrExternalSupplier => ⟨87,100⟩
    | .ontario, .school => ⟨93,100⟩
    | .ontario, .university | .ontario, .publicCollege | .ontario, .municipality => ⟨78,100⟩
    | .newBrunswick, .hospital | .newBrunswick, .school | .newBrunswick, .publicCollege => one
    | .newfoundlandLabrador, .municipality => ⟨5714,10000⟩
    | _, _ => ordinary

structure Activity where
  province : Province
  body : Body
  prescribed : Bool
  qualifying : Amount
  intendedShare : Amount

def components (designated : Bool) (entries : List Activity) : Option Amount := do
  let amounts ← entries.mapM fun x => do
    guard (fraction x.intendedShare)
    let body := if designated then Body.municipality else x.body
    let r := if designated then rule_ETA_259_4_PROV_COMP else rule_ETA_259_3_PROV_COMP
    calculated r [("specifiedProvincialRate", provincialRate x.province body x.prescribed),
      ("qualifyingAmount", x.qualifying), ("intendedShare", x.intendedShare)]
  return sum amounts

structure UseShare extends ProvinceShare where
  specifiedItem : Bool

/-- SOR/2010-151 s. 21. Include all use, including zero-comparison items. -/
def netProvincial (actual consideration supplyRate : Amount)
    (uses : List UseShare) : Option Amount := do
  guard (fraction supplyRate && consideration.den != 0)
  guard (amountEq (sum (uses.map (·.share))) one)
  let deductions ← uses.mapM fun u => do
    guard (fraction u.rate && fraction u.share)
    if u.specifiedItem then return zero
    return amountMul u.share (amountMul consideration (amountMin supplyRate u.rate))
  calculated rule_ETA_261_3_NET [("actualProvincialTax", actual), ("allocationTotal", sum deductions)]

inductive Comparison where
  | entryProvince | otherParticipating (hypotheticalTax : Amount)
  | nonparticipating | residual

/-- SOR/2010-151 s. 21.1(2)(a) and (b). Single plans use weight one. -/
def seriesTotal (actual : Amount) (entries : List (Comparison × Amount)) : Option Amount := do
  let amounts ← entries.mapM fun (route, share) => do
    guard (fraction share)
    let comparison := match route with
      | .entryProvince | .residual => actual
      | .otherParticipating q => q
      | .nonparticipating => zero
    calculated rule_ETA_261_31_SERIES [("actualProvincialTax", actual),
      ("comparisonTax", comparison), ("seriesShare", share)]
  return sum amounts

/-- Section 21.1(2)(c). Use the applicable hypothetical tax per province
and its resident share of the funds. -/
def fundsNet (actual : Amount) (entries : List (Amount × Amount)) : Option Amount := do
  guard (actual.den != 0)
  let weighted ← entries.mapM fun (tax, share) => do
    guard (tax.den != 0 && fraction share)
    return amountMul tax share
  return amountSub actual (sum weighted)

end CaLaw.RebateCalculations

namespace CaLaw.RebateCalculations
open CaLaw.Rules CaLaw.Rules.EtaRebates

inductive OwnerBand where
  | five | six | mixed (shareAtSeven shareAtSix : Amount)

inductive Home where
  | sale (consideration taxPaid : Amount)
  | leasedLand (possessionValue buildingPrice : Amount)
  | cooperative (consideration : Amount)
  | ownerBuilt (completionValue taxPaid : Amount) (band : OwnerBand)

/-- Compute the ordinary entitlement once before the first-buyer subtraction.
The flags are affirmative findings on the non-price facts for each track.
An ineligible track contributes zero. Malformed amounts give none. -/
def housing (home : Home) (ordinaryEligible additionalEligible : Bool) :
    Option (Amount × Amount) := do
  let (value, wider, lower, upper, bonus, phase, inputs) := match home with
    | .sale price tax =>
      (price, false, rule_ETA_254_2_H, rule_ETA_254_2_I,
       rule_ETA_254_2_1_F, rule_ETA_254_2_1_G, [("totalConsideration",price), ("taxPaid",tax)])
    | .leasedLand v price =>
      (v, true, rule_ETA_254_1_2_H, rule_ETA_254_1_2_I,
       rule_ETA_254_1_2_1_F, rule_ETA_254_1_2_1_G, [("possessionValue",v), ("buildingPrice",price)])
    | .cooperative price =>
      (price, true, rule_ETA_255_2_G, rule_ETA_255_2_H,
       rule_ETA_255_2_1_F, rule_ETA_255_2_1_G, [("totalConsideration",price)])
    | .ownerBuilt v tax band =>
      let (r, mix) := match band with
        | .five => (rule_ETA_256_2_FIVE, [])
        | .six => (rule_ETA_256_2_SIX, [])
        | .mixed a b => (rule_ETA_256_2_MIXED, [("shareAtSeven",a), ("shareAtSix",b)])
      (v, false, r, r, rule_ETA_256_2_1, rule_ETA_256_2_1,
       [("completionValue",v), ("taxPaid",tax)] ++ mix)
  guard (inputs.all fun p => p.2.den != 0 && p.2.num >= 0)
  if let .ownerBuilt _ _ (.mixed a b) := home then
    guard (amountLe (amountAdd a b) one)
  let ordinary ← if ordinaryEligible &&
      !amountLe (Amount.ofInt (if wider then 472500 else 450000)) value then
      calculated (if amountLe value (Amount.ofInt (if wider then 367500 else 350000))
        then lower else upper) inputs
    else pure zero
  let extra ← if additionalEligible &&
      !amountLe (Amount.ofInt (if wider then 1575000 else 1500000)) value then
      calculated (if amountLe value (Amount.ofInt (if wider then 1050000 else 1000000))
        then bonus else phase) (("ordinaryEntitlement",ordinary) :: inputs)
    else pure zero
  return (ordinary, extra)

structure TaxItem where
  amount : Amount
  inputCredit : Bool := false
  recoverable : Bool := false
  adjustedByNote : Bool := false

/-- One row per tax item included in total tax charged. A row satisfying
multiple recovery tests is removed just once. -/
def noncreditable (items : List TaxItem) : Option Amount :=
  let recovered := items.filter fun t => t.inputCredit || t.recoverable || t.adjustedByNote
  calculated rule_ETA_259_NCT [("totalTaxCharged", sum (items.map (·.amount))),
    ("recoverablePortion", sum (recovered.map (·.amount)))]

end CaLaw.RebateCalculations

namespace CaLaw.RebateCalculations
open CaLaw.Rules CaLaw.Rules.EtaRebates

/-- Section 257. B is the separately recomputed tax content without B or K
at any stage, including the pre-entry content. C disregards s. 167 alone. -/
def publicSectorLimit (content recomputed saleTax : Amount) : Option Amount := do
  guard (saleTax.den != 0)
  let ratio ← quotient content recomputed
  return amountMin content (amountMul ratio saleTax)

/-- Section 259(15). Preserve the sign if value fell. -/
def facilityAdjustment (otherwisePayable atSupply atJan2005 : Amount) : Option Amount := do
  guard (otherwisePayable.den != 0)
  let weight ← quotient (amountSub atSupply atJan2005) atSupply
  return amountMul otherwisePayable weight

structure RecoveryItem where
  /-- Tax under 165(1), 212, 218 or 218.01. -/
  listedFederalTax : Bool
  credits : Amount
  entitlements259 : Amount
  payableOrPrepaid : Amount

/-- Section 261.01. Apply the SLFI scope to every component before taking
the quotient. A zero fiscal-year denominator has no computed value. -/
def recoveryRate (selectedAtAnyTime : Bool) (entries : List RecoveryItem) : Option Amount := do
  let eligible := entries.filter fun row => !selectedAtAnyTime || row.listedFederalTax
  let credits := sum (eligible.map (·.credits))
  let rebates := sum (eligible.map (·.entitlements259))
  let gross := sum (eligible.map (·.payableOrPrepaid))
  let rate ← quotient (amountAdd credits rebates) gross
  return amountMin one rate

/-- Section 254.1. The price is the sum of building consideration after
excluding the portions allocated to land rent and purchase options. -/
def netBuildingPrice (charges : List Amount) (landRent landOption : Amount) : Option Amount := do
  let price := amountSub (sum charges) (amountAdd landRent landOption)
  guard (price.den != 0 && price.num >= 0)
  return price

end CaLaw.RebateCalculations

namespace CaLaw.RebateCalculations
open CaLaw.Rules CaLaw.Rules.EtaRebates

def federalRate : Body → Option Amount
  | .nonselectedCharityOrNonprofit => some ⟨50,100⟩
  | .hospital | .facilityOperatorOrExternalSupplier => some ⟨83,100⟩
  | .school => some ⟨68,100⟩
  | .university | .publicCollege => some ⟨67,100⟩
  | .municipality => some one
  | .other => none

def qualifyingNonprofit (nonprofit : Bool) (governmentFunding : Amount) : Bool :=
  nonprofit && fraction governmentFunding && amountLe ⟨40,100⟩ governmentFunding

/-- Sections 259(3) and (4) after the exclusions and activity weighting.
The prescribed branch takes the per-province components instead of the
single provincial base. -/
def publicBody (designated : Bool) (body : Body) (federalBase provincialBase rate : Amount)
    (prescribed : Option (List Activity)) : Option Amount := do
  let federal ← federalRate (if designated then .municipality else body)
  match prescribed with
  | some entries =>
    let total ← components designated entries
    if designated then
      let a ← calculated rule_ETA_259_4_A [("federalRate", federal), ("weightedFederalBase", federalBase)]
      let b ← calculated rule_ETA_259_4_B_PRESC [("prescribedAmount", total)]
      return amountAdd a b
    calculated rule_ETA_259_3_PRESCRIBED [("federalRate", federal), ("federalBase", federalBase),
      ("prescribedAmount", total)]
  | none =>
    guard (fraction rate)
    if designated then
      let a ← calculated rule_ETA_259_4_A [("federalRate", federal), ("weightedFederalBase", federalBase)]
      let b ← calculated rule_ETA_259_4_B [("provincialRate", rate), ("weightedProvincialBase", provincialBase)]
      return amountAdd a b
    calculated rule_ETA_259_3_GENERAL [("federalRate", federal), ("federalBase", federalBase),
      ("provincialRate", rate), ("provincialBase", provincialBase)]

structure Increment where
  body : Body
  federalAmount : Amount
  provincialAmount : Amount
  federalUse : Amount
  provincialUse : Amount
  provinceRate : Amount

/-- Apply the federal and provincial increments activity by activity.
The 50% base is included once. For the prescribed branch, provide distinct
eligible base items with the regulatory 50% share, omitting zero-rate items.
The caller supplies the applicable province rate at each reference time. -/
def overlap (baseItems : List Amount) (rows : List Increment) : Option Amount := do
  let adjustments ← rows.mapM fun r => do
    guard (fraction r.federalUse && fraction r.provincialUse && fraction r.provinceRate)
    let rate ← federalRate r.body
    calculated rule_ETA_259_4_1_OTHER [("overlapBase", zero),
      ("weightedFederalBase", amountMul r.federalAmount r.federalUse), ("federalRate", rate),
      ("weightedProvincialBase", amountMul r.provincialAmount r.provincialUse),
      ("provincialRate", r.provinceRate)]
  let result := amountAdd (amountMul ⟨1,2⟩ (sum baseItems)) (sum adjustments)
  guard (result.den != 0)
  return result

/-- Section 259(4.3). Municipality status is determined independently of
designation. The hypothetical federal share is zero. -/
def additional259 (ordinary : Amount) (nlMunicipality : Bool)
    (otherActivityProvincialBases : List Amount) : Option Amount :=
  calculated rule_ETA_259_4_3 [("ordinaryEntitlement", ordinary),
    ("additionApplies", if nlMunicipality then zero else one),
    ("hypotheticalEntitlement", amountMul ⟨1,2⟩ (sum otherActivityProvincialBases))]

end CaLaw.RebateCalculations
