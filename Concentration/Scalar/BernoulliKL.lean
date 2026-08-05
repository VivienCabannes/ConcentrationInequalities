import Mathlib.Analysis.SpecialFunctions.BinaryEntropy
import Mathlib.Analysis.SpecialFunctions.Log.ENNRealLogExp
import Mathlib.InformationTheory.KullbackLeibler.KLFun

open Real
open scoped ENNReal unitInterval

namespace InformationTheory

/-- The finite binary relative-entropy formula. The outer endpoint-complete
definition below replaces its junk values when `p` is zero or one. -/
noncomputable def bernoulliKLReal (q p : I) : ℝ :=
  (p : ℝ) * klFun ((q : ℝ) / (p : ℝ)) +
    (1 - (p : ℝ)) * klFun ((1 - (q : ℝ)) / (1 - (p : ℝ)))

/-- Binary relative entropy `D(Ber(q) ‖ Ber(p))`, including its infinite
values when the reference Bernoulli law does not support the target law. -/
noncomputable def bernoulliKL (q p : I) : ℝ≥0∞ :=
  if p = 0 then
    if q = 0 then 0 else ∞
  else if p = 1 then
    if q = 1 then 0 else ∞
  else ENNReal.ofReal (bernoulliKLReal q p)

@[simp]
lemma bernoulliKLReal_nonneg (q p : I) : 0 ≤ bernoulliKLReal q p := by
  apply add_nonneg
  · exact mul_nonneg (unitInterval.nonneg p)
      (klFun_nonneg (div_nonneg (unitInterval.nonneg q) (unitInterval.nonneg p)))
  · exact mul_nonneg (unitInterval.one_minus_nonneg p)
      (klFun_nonneg (div_nonneg (unitInterval.one_minus_nonneg q)
        (unitInterval.one_minus_nonneg p)))

@[simp]
lemma bernoulliKLReal_self (p : I) : bernoulliKLReal p p = 0 := by
  by_cases hp_zero : p = 0
  · subst p
    simp [bernoulliKLReal, klFun_zero, klFun_one]
  by_cases hp_one : p = 1
  · subst p
    simp [bernoulliKLReal, klFun_zero, klFun_one]
  have hp_zero' : (p : ℝ) ≠ 0 := unitInterval.coe_ne_zero.mpr hp_zero
  have hp_one' : (p : ℝ) ≠ 1 := unitInterval.coe_ne_one.mpr hp_one
  have hp_sub : 1 - (p : ℝ) ≠ 0 := sub_ne_zero.mpr hp_one'.symm
  rw [bernoulliKLReal, div_self hp_zero', klFun_one,
    div_self hp_sub, klFun_one]
  ring

lemma bernoulliKLReal_eq_mul_log_add_mul_log (q : I) {p : I}
    (hp_zero : p ≠ 0) (hp_one : p ≠ 1) :
    bernoulliKLReal q p =
      (q : ℝ) * log ((q : ℝ) / (p : ℝ)) +
        (1 - (q : ℝ)) * log ((1 - (q : ℝ)) / (1 - (p : ℝ))) := by
  have hp_zero' : (p : ℝ) ≠ 0 := unitInterval.coe_ne_zero.mpr hp_zero
  have hp_one' : (p : ℝ) ≠ 1 := unitInterval.coe_ne_one.mpr hp_one
  have hp_sub : 1 - (p : ℝ) ≠ 0 := sub_ne_zero.mpr hp_one'.symm
  rw [bernoulliKLReal, klFun_apply, klFun_apply]
  field_simp [hp_zero', hp_sub]
  ring

@[simp]
lemma bernoulliKLReal_zero {p : I} (hp_zero : p ≠ 0) (hp_one : p ≠ 1) :
    bernoulliKLReal 0 p = -log (1 - (p : ℝ)) := by
  rw [bernoulliKLReal_eq_mul_log_add_mul_log 0 hp_zero hp_one]
  norm_num

@[simp]
lemma bernoulliKLReal_one {p : I} (hp_zero : p ≠ 0) (hp_one : p ≠ 1) :
    bernoulliKLReal 1 p = -log (p : ℝ) := by
  rw [bernoulliKLReal_eq_mul_log_add_mul_log 1 hp_zero hp_one]
  norm_num

@[simp]
lemma bernoulliKL_self (p : I) : bernoulliKL p p = 0 := by
  by_cases hp_zero : p = 0
  · simp [hp_zero, bernoulliKL]
  by_cases hp_one : p = 1
  · simp [hp_one, bernoulliKL]
  simp [bernoulliKL, hp_zero, hp_one]

lemma bernoulliKL_eq_top_of_right_eq_zero {q p : I} (hp : p = 0) (hq : q ≠ 0) :
    bernoulliKL q p = ∞ := by
  simp [bernoulliKL, hp, hq]

lemma bernoulliKL_eq_top_of_right_eq_one {q p : I} (hp : p = 1) (hq : q ≠ 1) :
    bernoulliKL q p = ∞ := by
  simp [bernoulliKL, hp, hq]

lemma bernoulliKL_eq_ofReal (q : I) {p : I} (hp_zero : p ≠ 0) (hp_one : p ≠ 1) :
    bernoulliKL q p = ENNReal.ofReal (bernoulliKLReal q p) := by
  simp [bernoulliKL, hp_zero, hp_one]

lemma bernoulliKL_ne_top (q : I) {p : I} (hp_zero : p ≠ 0) (hp_one : p ≠ 1) :
    bernoulliKL q p ≠ ∞ := by
  rw [bernoulliKL_eq_ofReal q hp_zero hp_one]
  exact ENNReal.ofReal_ne_top

lemma bernoulliKL_zero {p : I} (hp_zero : p ≠ 0) (hp_one : p ≠ 1) :
    bernoulliKL 0 p = ENNReal.ofReal (-log (1 - (p : ℝ))) := by
  rw [bernoulliKL_eq_ofReal 0 hp_zero hp_one, bernoulliKLReal_zero hp_zero hp_one]

lemma bernoulliKL_one {p : I} (hp_zero : p ≠ 0) (hp_one : p ≠ 1) :
    bernoulliKL 1 p = ENNReal.ofReal (-log (p : ℝ)) := by
  rw [bernoulliKL_eq_ofReal 1 hp_zero hp_one, bernoulliKLReal_one hp_zero hp_one]

lemma bernoulliKL_eq_top_iff {q p : I} :
    bernoulliKL q p = ∞ ↔
      (p = 0 ∧ q ≠ 0) ∨ (p = 1 ∧ q ≠ 1) := by
  simp only [bernoulliKL]
  split_ifs <;> simp_all

end InformationTheory
