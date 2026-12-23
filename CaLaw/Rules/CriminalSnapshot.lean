import CaLaw.Rules.CcIdentityPersonation
import CaLaw.Rules.CcSecretCommissionsRelatedOffences
import CaLaw.Rules.CcSpecialTheftRules
import CaLaw.Rules.CcTrademarksWreck
import CaLaw.Rules.ForgeryDocuments
import CaLaw.Rules.SentencingDischarge

/-! Typed condition queries for the pinned Criminal Code consolidation.
The date selects the source version, not the date of an alleged offence.
A match describes a local condition only. It does not resolve exceptions,
transitional law, or the ultimate legal outcome. -/
namespace CaLaw.Rules.CriminalSnapshot

structure Date where
  year : Nat
  month : Nat
  day : Nat
  deriving Repr, DecidableEq

/-- lims:pit-date in both C-46 XML roots. Do not extrapolate to current-date. -/
def snapshot : Date := ⟨2026, 7, 18⟩

inductive Facts where
  | forgery (c : ForgeryDocuments.Facts)
  | identity (c : IdentityCase)
  | commissions (c : List CcSecretCommissionsRelatedOffences.CommissionFact)
  | theft (c : SpecialTheftCase)
  | trademarks (c : List CcTrademarksWreck.TrademarkWreckFact)
  | discharge (c : SentencingDischarge.CaseFacts)

inductive Result where
  | unsupportedDate
  | unknownRule
  | noTypedCondition
  | evaluated (holds : Bool)
  deriving Repr, DecidableEq

private def lookup (id : String) (rules : List Rule) (test : Rule → Option Bool) : Result :=
  match rules.find? (·.id == id) with
  | none => .unknownRule
  | some r => match test r with
    | none => .noTypedCondition
    | some b => .evaluated b

def query (date : Date) (id : String) (facts : Facts) : Result :=
  if date ≠ snapshot then .unsupportedDate else
  match facts with
  | .forgery c => lookup id ForgeryDocuments.rules fun r =>
      r.forgeryCond.map fun _ => ForgeryDocuments.matchesCase r c
  | .identity c => lookup id CcIdentityPersonation.rules fun r =>
      r.identityCond.map fun _ => CcIdentityPersonation.matchesCase r c
  | .commissions c => lookup id CcSecretCommissionsRelatedOffences.rules fun r =>
      r.commissionCond.map fun _ => CcSecretCommissionsRelatedOffences.evalCommission r c
  | .theft c => lookup id CcSpecialTheftRules.rules fun r =>
      r.specialTheftCond.map fun _ => CcSpecialTheftRules.applies r c
  | .trademarks c => lookup id CcTrademarksWreck.rules fun r =>
      r.trademarkWreckCond.map fun _ => CcTrademarksWreck.evalTrademarkWreck r c
  | .discharge c => lookup id SentencingDischarge.rules fun r =>
      r.dischargeCond.map fun _ => SentencingDischarge.applies r c

theorem outsideSnapshot (d : Date) (id : String) (c : Facts) (h : d ≠ snapshot) :
    query d id c = .unsupportedDate := by simp [query, h]

example : query snapshot "CC-730-1" (.theft (.oysters false false false)) = .unknownRule := by decide
example : query snapshot "CC-424-PROTECTED" (.commissions []) = .evaluated false := by decide

example : query snapshot "CC-327-4" (.theft (.oysters false false false)) = .noTypedCondition := by decide
example : query snapshot "CC-731.1-1" (.discharge { now := 9, probationOrderAt := some 10 }) =
    .evaluated true := by decide
example : query snapshot "CC-731.1-1" (.discharge { now := 10, probationOrderAt := some 10 }) =
    .evaluated false := by decide

example : query snapshot "CC-402.2-3" (.identity { definitionUse := .theft }) =
    .evaluated true := by decide
example : query snapshot "CC-366-1-A" (.forgery (.maker true true false false)) =
    .evaluated true := by decide

private def wreck (seconds : Nat) : Facts :=
  .trademarks [.receivedWreck, .knowsWreck, .sourceNotOwner, .sourceNotReceiver,
    .unreportedFor seconds]

example : query snapshot "CC-415-B" (wreck 172800) = .evaluated false := by decide
example : query snapshot "CC-415-B" (wreck 172801) = .evaluated true := by decide

end CaLaw.Rules.CriminalSnapshot
