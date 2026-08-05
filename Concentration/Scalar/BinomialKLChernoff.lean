import Concentration.Scalar.BernoulliBinomialMGF
import Concentration.Scalar.BernoulliKL

open InformationTheory MeasureTheory Real
open scoped ENNReal ProbabilityTheory unitInterval

namespace ProbabilityTheory

/-- The endpoint-complete exponential binary-KL rate for `n` Bernoulli trials. -/
noncomputable def binomialKLChernoffBound (n : ℕ) (q p : I) : ℝ≥0∞ :=
  EReal.exp (-((n : EReal) * (bernoulliKL q p : EReal)))

@[simp]
lemma binomialKLChernoffBound_zero (q p : I) :
    binomialKLChernoffBound 0 q p = 1 := by
  simp [binomialKLChernoffBound]

lemma binomialKLChernoffBound_eq_ofReal_exp (n : ℕ) (q : I) {p : I}
    (hp_zero : p ≠ 0) (hp_one : p ≠ 1) :
    binomialKLChernoffBound n q p =
      ENNReal.ofReal (exp (-(n : ℝ) * bernoulliKLReal q p)) := by
  rw [binomialKLChernoffBound, bernoulliKL_eq_ofReal q hp_zero hp_one,
    EReal.coe_ennreal_ofReal, max_eq_left (bernoulliKLReal_nonneg q p)]
  norm_cast

private lemma map_cast_binomial_param_zero (n : ℕ) :
    Bin(ℝ, n, (0 : I)) = Measure.dirac 0 := by
  simp [binomial]

private lemma map_cast_binomial_param_one (n : ℕ) :
    Bin(ℝ, n, (1 : I)) = Measure.dirac (n : ℝ) := by
  simp [binomial]

private lemma map_cast_binomial_apply_Iic_zero (n : ℕ) (p : I) :
    Bin(ℝ, n, p) (Set.Iic 0) = ENNReal.ofReal ((1 - (p : ℝ)) ^ n) := by
  rw [Measure.map_apply (by fun_prop) measurableSet_Iic]
  have hpre : (Nat.cast : ℕ → ℝ) ⁻¹' Set.Iic 0 = {0} := by
    ext k
    simp
  rw [hpre, ← ofReal_measureReal, binomial_real_zero]

private lemma map_cast_binomial_apply_Ici_self (n : ℕ) (p : I) :
    Bin(ℝ, n, p) (Set.Ici (n : ℝ)) = ENNReal.ofReal ((p : ℝ) ^ n) := by
  rw [Measure.map_apply (by fun_prop) measurableSet_Ici]
  have hpre : (Nat.cast : ℕ → ℝ) ⁻¹' Set.Ici (n : ℝ) = Set.Ici n := by
    ext k
    simp
  rw [hpre]
  have hevent : Bin(n, p) (Set.Ici n) = Bin(n, p) {n} := by
    apply measure_congr
    filter_upwards [ae_le_of_hasLaw_binomial (HasLaw.id : HasLaw id Bin(n, p) Bin(n, p))]
      with k hk
    simp only [Set.mem_Ici, Set.mem_singleton_iff]
    omega
  rw [hevent, ← ofReal_measureReal, binomial_real_self]

end ProbabilityTheory
