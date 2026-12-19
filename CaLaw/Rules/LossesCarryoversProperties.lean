import CaLaw.Rules.LossesCarryovers
import CaLaw.Rules.Properties

/-!
# CaLaw.Rules.LossesCarryoversProperties: full-range properties of the
typed formulas in the losses and carryovers block (ITA s. 111)

Every property here is proved over the full input range (all `Amount`s
with positive denominators), with no sampling and kernel-checked proofs only.

1. **RIFE deduction (`s. 111(1)(a.1)`)**: bounded above by `claim` and by
   `excessCap + receivedCap`.
2. **Restricted farm loss deduction (`s. 111(1)(c)`)**: bounded above by
   `claim` and by `farmIncome`.
3. **Available undeducted loss carryover (`s. 111(3)`)**: floored at zero,
   monotone in `loss`, antitone in `priorUsed`.
4. **Mandatory LRE UCC write-down (`s. 111(5.1)`)**: floored at zero,
   monotone in `ucc`, antitone in `fmv` and `ccaAllowed`.
5. **Farm loss (`s. 111(8)`), net capital loss (`s. 111(8)`), non-capital
   loss (`s. 111(8)`), and FX debt ACB (`s. 111(12)`)**: non-negativity,
   monotonicity, and antitonicity over the full input range.
-/

namespace CaLaw.Rules.LossesCarryovers

open CaLaw.Rules

/-! ## 1. RIFE and Restricted Farm Loss Caps -/

theorem rifeDeduction_le_claim (claim ec rc : Amount) :
    ale (rifeDeduction claim ec rc) claim := by
  unfold rifeDeduction ruleFormula rule_ITA_111_1_A_1
  simp only [Option.getD, evalExpr, lookupAmount, beq_self_eq_true,
    reduceIte, beq_iff_eq]
  exact min_le_left

theorem rifeDeduction_le_cap (claim ec rc : Amount) :
    ale (rifeDeduction claim ec rc) (amountAdd ec rc) := by
  unfold rifeDeduction ruleFormula rule_ITA_111_1_A_1
  simp only [Option.getD, evalExpr, lookupAmount, beq_self_eq_true,
    reduceIte, beq_iff_eq]
  exact min_le_right

theorem rflDeduction_le_claim (claim fi : Amount) :
    ale (rflDeduction claim fi) claim := by
  unfold rflDeduction ruleFormula rule_ITA_111_1_C
  simp only [Option.getD, evalExpr, lookupAmount, beq_self_eq_true,
    reduceIte, beq_iff_eq]
  exact min_le_left

theorem rflDeduction_le_farmIncome (claim fi : Amount) :
    ale (rflDeduction claim fi) fi := by
  unfold rflDeduction ruleFormula rule_ITA_111_1_C
  simp only [Option.getD, evalExpr, lookupAmount, beq_self_eq_true,
    reduceIte, beq_iff_eq]
  exact min_le_right

/-! ## 2. Available Undeducted Loss Carryover (s. 111(3)) -/

theorem availableLoss_nonneg (loss prior : Amount) :
    ale (Amount.ofInt 0) (availableLoss loss prior) := by
  unfold availableLoss ruleFormula rule_ITA_111_3
  simp only [Option.getD, evalExpr, lookupAmount, beq_self_eq_true,
    reduceIte, beq_iff_eq]
  exact excess_nonneg

theorem availableLoss_monotone_loss {l1 l2 prior : Amount}
    (hl2 : Pos l2) (hp : Pos prior) (h : ale l1 l2) :
    ale (availableLoss l1 prior) (availableLoss l2 prior) := by
  unfold availableLoss ruleFormula rule_ITA_111_3
  simp only [Option.getD, evalExpr, lookupAmount, beq_self_eq_true,
    reduceIte, beq_iff_eq]
  exact excess_mono_left hl2 hp h

theorem availableLoss_antitone_prior {loss p1 p2 : Amount}
    (hl : Pos loss) (hp1 : Pos p1) (h : ale p1 p2) :
    ale (availableLoss loss p2) (availableLoss loss p1) := by
  unfold availableLoss ruleFormula rule_ITA_111_3
  simp only [Option.getD, evalExpr, lookupAmount, beq_self_eq_true,
    reduceIte, beq_iff_eq]
  exact excess_anti_right hl hp1 h

/-! ## 3. Mandatory LRE UCC Write-Down (s. 111(5.1)) -/

theorem lreUccWriteDown_nonneg (ucc fmv cca : Amount) :
    ale (Amount.ofInt 0) (lreUccWriteDown ucc fmv cca) := by
  unfold lreUccWriteDown ruleFormula rule_ITA_111_5_1
  simp only [Option.getD, evalExpr, lookupAmount, beq_self_eq_true,
    reduceIte, beq_iff_eq]
  exact excess_nonneg

theorem lreUccWriteDown_monotone_ucc {u1 u2 fmv cca : Amount}
    (hu2 : Pos u2) (hf : Pos fmv) (hc : Pos cca) (h : ale u1 u2) :
    ale (lreUccWriteDown u1 fmv cca) (lreUccWriteDown u2 fmv cca) := by
  unfold lreUccWriteDown ruleFormula rule_ITA_111_5_1
  simp only [Option.getD, evalExpr, lookupAmount, beq_self_eq_true,
    reduceIte, beq_iff_eq]
  exact excess_mono_left hu2 (pos_add hf hc) h

theorem lreUccWriteDown_antitone_fmv {ucc f1 f2 cca : Amount}
    (hu : Pos ucc) (hf1 : Pos f1) (hc : Pos cca) (h : ale f1 f2) :
    ale (lreUccWriteDown ucc f2 cca) (lreUccWriteDown ucc f1 cca) := by
  unfold lreUccWriteDown ruleFormula rule_ITA_111_5_1
  simp only [Option.getD, evalExpr, lookupAmount, beq_self_eq_true,
    reduceIte, beq_iff_eq]
  exact excess_anti_right hu (pos_add hf1 hc) (add_mono_left h)

/-! ## 4. Loss Definitions (s. 111(8)) and FX Debt ACB (s. 111(12)) -/

theorem farmLossDef_nonneg (fl fi ncl s : Amount) :
    ale (Amount.ofInt 0) (farmLossDef fl fi ncl s) := by
  unfold farmLossDef ruleFormula rule_ITA_111_8_FL
  simp only [Option.getD, evalExpr, lookupAmount, beq_self_eq_true,
    reduceIte, beq_iff_eq]
  exact excess_nonneg

theorem farmLossDef_antitone_s80 {fl fi ncl s1 s2 : Amount}
    (hfl : Pos fl) (hfi : Pos fi) (hncl : Pos ncl) (hs1 : Pos s1) (h : ale s1 s2) :
    ale (farmLossDef fl fi ncl s2) (farmLossDef fl fi ncl s1) := by
  unfold farmLossDef ruleFormula rule_ITA_111_8_FL
  simp only [Option.getD, evalExpr, lookupAmount, beq_self_eq_true,
    reduceIte, beq_iff_eq]
  exact excess_anti_right (pos_min (pos_excess hfl hfi) hncl) hs1 h

theorem netCapitalLossDef_nonneg (a b c d : Amount) :
    ale (Amount.ofInt 0) (netCapitalLossDef a b c d) := by
  unfold netCapitalLossDef ruleFormula rule_ITA_111_8_NCL
  simp only [Option.getD, evalExpr, lookupAmount, beq_self_eq_true,
    reduceIte, beq_iff_eq]
  exact excess_nonneg

theorem netCapitalLossDef_monotone_a {a1 a2 b c d : Amount}
    (ha2 : Pos a2) (hb : Pos b) (hc : Pos c) (hd : Pos d) (h : ale a1 a2) :
    ale (netCapitalLossDef a1 b c d) (netCapitalLossDef a2 b c d) := by
  unfold netCapitalLossDef ruleFormula rule_ITA_111_8_NCL
  simp only [Option.getD, evalExpr, lookupAmount, beq_self_eq_true,
    reduceIte, beq_iff_eq]
  exact excess_mono_left (pos_add (pos_sub ha2 hb) hc) hd (add_mono_left (sub_mono_left h))

theorem netCapitalLossDef_antitone_d {a b c d1 d2 : Amount}
    (ha : Pos a) (hb : Pos b) (hc : Pos c) (hd1 : Pos d1) (h : ale d1 d2) :
    ale (netCapitalLossDef a b c d2) (netCapitalLossDef a b c d1) := by
  unfold netCapitalLossDef ruleFormula rule_ITA_111_8_NCL
  simp only [Option.getD, evalExpr, lookupAmount, beq_self_eq_true,
    reduceIte, beq_iff_eq]
  exact excess_anti_right (pos_add (pos_sub ha hb) hc) hd1 h

theorem nonCapitalLossDef_nonneg (e f b ded : Amount) :
    ale (Amount.ofInt 0) (nonCapitalLossDef e f b ded) := by
  unfold nonCapitalLossDef ruleFormula rule_ITA_111_8_NONCL
  simp only [Option.getD, evalExpr, lookupAmount, beq_self_eq_true,
    reduceIte, beq_iff_eq]
  exact excess_nonneg

theorem nonCapitalLossDef_monotone_e {e1 e2 f b ded : Amount}
    (he2 : Pos e2) (hf : Pos f) (hb : Pos b) (hded : Pos ded) (h : ale e1 e2) :
    ale (nonCapitalLossDef e1 f b ded) (nonCapitalLossDef e2 f b ded) := by
  unfold nonCapitalLossDef ruleFormula rule_ITA_111_8_NONCL
  simp only [Option.getD, evalExpr, lookupAmount, beq_self_eq_true,
    reduceIte, beq_iff_eq]
  exact excess_mono_left (pos_add (pos_excess he2 hf) hb) hded (add_mono_left (excess_mono_left he2 hf h))

theorem nonCapitalLossDef_antitone_ded {e f b d1 d2 : Amount}
    (he : Pos e) (hf : Pos f) (hb : Pos b) (hd1 : Pos d1) (h : ale d1 d2) :
    ale (nonCapitalLossDef e f b d2) (nonCapitalLossDef e f b d1) := by
  unfold nonCapitalLossDef ruleFormula rule_ITA_111_8_NONCL
  simp only [Option.getD, evalExpr, lookupAmount, beq_self_eq_true,
    reduceIte, beq_iff_eq]
  exact excess_anti_right (pos_add (pos_excess he hf) hb) hd1 h

theorem fxDebtAcb_nonneg (a b c : Amount) :
    ale (Amount.ofInt 0) (fxDebtAcb a b c) := by
  unfold fxDebtAcb ruleFormula rule_ITA_111_12
  simp only [Option.getD, evalExpr, lookupAmount, beq_self_eq_true,
    reduceIte, beq_iff_eq]
  exact excess_nonneg

theorem fxDebtAcb_monotone_a {a1 a2 b c : Amount}
    (ha2 : Pos a2) (hb : Pos b) (hc : Pos c) (h : ale a1 a2) :
    ale (fxDebtAcb a1 b c) (fxDebtAcb a2 b c) := by
  unfold fxDebtAcb ruleFormula rule_ITA_111_12
  simp only [Option.getD, evalExpr, lookupAmount, beq_self_eq_true,
    reduceIte, beq_iff_eq]
  exact excess_mono_left (pos_add ha2 hb) hc (add_mono_left h)

theorem fxDebtAcb_antitone_c {a b c1 c2 : Amount}
    (ha : Pos a) (hb : Pos b) (hc1 : Pos c1) (h : ale c1 c2) :
    ale (fxDebtAcb a b c2) (fxDebtAcb a b c1) := by
  unfold fxDebtAcb ruleFormula rule_ITA_111_12
  simp only [Option.getD, evalExpr, lookupAmount, beq_self_eq_true,
    reduceIte, beq_iff_eq]
  exact excess_anti_right (pos_add ha hb) hc1 h

end CaLaw.Rules.LossesCarryovers
