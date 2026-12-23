/-!
# Income Tax Act, specified shareholder, ss. 55(3.3) and (3.4)

Compare the two textual substitutions recorded in the June 18, 2026
consolidation. This module models the ownership limbs, not the independent
personal-services deeming route in paragraph (d) of the definition.
See verifications/ita-capital-gains-definitions/section-55-3-4.md.
-/
namespace CaLaw.ItaSpecifiedShareholder

/-- The two uses of paragraph (3.2)(h) have different coverage. -/
inductive Purpose where
  | qualifiedPerson | vendorBi | paragraphHForBiii | paragraphHOtherwise | other
  deriving BEq, DecidableEq

def Purpose.applies33 : Purpose → Bool
  | .vendorBi | .paragraphHForBiii | .paragraphHOtherwise => true
  | _ => false

def Purpose.applies34 : Purpose → Bool
  | .qualifiedPerson | .vendorBi | .paragraphHForBiii => true
  | _ => false

/-- One class at one observation time in the taxation year. Use a common
    scale for fractional deemed interests. Ownership is after attribution. -/
structure Holding where
  issued : Nat
  owned : Nat
  issuedPositive : 0 < issued
  bounded : owned ≤ issued

def Holding.tenPercent (h : Holding) : Bool :=
  decide (10 * h.owned ≥ h.issued)

structure IssuerClass extends Holding where
  specifiedClass : Bool

/-- The relationship is established by the caller. The interest here is the
    related corporation's interest in the issuer, not the taxpayer's stake. -/
structure RelatedClass extends Holding where
  significantDirectOrIndirectInterest : Bool

structure Observation where
  issuer : List IssuerClass
  related : List RelatedClass

def issuerLimb (p : Purpose) (o : Observation) : Bool :=
  o.issuer.any fun h => h.tenPercent && !(p.applies34 && h.specifiedClass)

def relatedLimb (narrow : Bool) (o : Observation) : Bool :=
  o.related.any fun h => h.tenPercent && (!narrow || h.significantDirectOrIndirectInterest)

/-- In English the replacement in (3.4) ends before the separate target of (3.3). -/
def english (p : Purpose) (o : Observation) : Bool :=
  issuerLimb p o || relatedLimb p.applies33 o

/-- In French both substitutions address the same words. Retain both
    possible treatments of the significant-interest qualification. -/
inductive Overlap where
  | preserveRestriction | widerReplacement
  deriving BEq

def frenchLiteral (policy : Overlap) (p : Purpose) (o : Observation) : Bool :=
  if p.applies34 then
    issuerLimb p o && relatedLimb (p.applies33 && policy == .preserveRestriction) o
  else english p o

structure Comparison where
  englishOr : Bool
  frenchAndPreserving33 : Bool
  frenchAndReplacing33 : Bool
  deriving DecidableEq, Repr

/-- A match must occur at a single observation. Do not join separate dates. -/
def compareYear (p : Purpose) (observations : List Observation) : Comparison :=
  ⟨observations.any (english p),
   observations.any (frenchLiteral .preserveRestriction p),
   observations.any (frenchLiteral .widerReplacement p)⟩

theorem unaffected (policy : Overlap) (p : Purpose) (o : Observation)
    (h : p.applies34 = false) : frenchLiteral policy p o = english p o := by
  simp [frenchLiteral, h]

/-- Holding the treatment of (3.3) fixed, exactly one satisfied limb is
    necessary and sufficient for disagreement where (3.4) applies. -/
theorem disagreement_iff (p : Purpose) (o : Observation) (h : p.applies34 = true) :
    english p o ≠ frenchLiteral .preserveRestriction p o ↔
    issuerLimb p o ≠ relatedLimb p.applies33 o := by
  simp only [english, frenchLiteral, h, if_true, show
    (Overlap.preserveRestriction == Overlap.preserveRestriction) = true from rfl, Bool.and_true]
  cases issuerLimb p o <;> cases relatedLimb p.applies33 o <;> decide

private def tenth : Holding := ⟨100, 10, by decide, by decide⟩
private def issuerOnly : Observation := ⟨[⟨tenth, false⟩], []⟩
private def relatedOnly : Observation := ⟨[], [⟨tenth, true⟩]⟩

theorem divergence_without_overlap :
    compareYear .qualifiedPerson [issuerOnly] = ⟨true, false, false⟩ := by decide

theorem overlap_changes_result :
    compareYear .vendorBi [⟨issuerOnly.issuer, [⟨tenth, false⟩]⟩] =
      ⟨true, false, true⟩ := by decide

theorem no_cross_date_join :
    compareYear .qualifiedPerson [issuerOnly, relatedOnly] = ⟨true, false, false⟩ := by decide

theorem exact_tenth_in_both :
    compareYear .paragraphHForBiii [⟨issuerOnly.issuer, relatedOnly.related⟩] =
      ⟨true, true, true⟩ := by decide

theorem specified_class_excluded :
    compareYear .qualifiedPerson [⟨[⟨tenth, true⟩], []⟩] = ⟨false, false, false⟩ := by decide

theorem below_tenth :
    compareYear .qualifiedPerson [⟨[⟨⟨100, 9, by decide, by decide⟩, false⟩], []⟩] =
      ⟨false, false, false⟩ := by decide

end CaLaw.ItaSpecifiedShareholder
