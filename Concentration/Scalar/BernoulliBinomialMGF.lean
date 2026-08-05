import Mathlib.Probability.Distributions.Binomial
import Mathlib.Probability.Moments.Basic

open MeasureTheory Real
open scoped ProbabilityTheory unitInterval

namespace ProbabilityTheory

/-- The moment-generating function of a two-point Bernoulli measure. -/
lemma mgf_id_bernoulliMeasure (x y : ℝ) (p : I) (t : ℝ) :
    mgf id Ber(x, y, p) t =
      (p : ℝ) * exp (t * x) + (1 - (p : ℝ)) * exp (t * y) := by
  rw [mgf, integral_bernoulliMeasure]
  simp only [id_eq, smul_eq_mul]

/-- The MGF of the Bernoulli measure with mass `p` at `1` and mass `1 - p` at `0`. -/
lemma mgf_id_bernoulliMeasure_one_zero (p : I) (t : ℝ) :
    mgf id Ber((1 : ℝ), 0, p) t =
      1 + (p : ℝ) * (exp t - 1) := by
  rw [mgf_id_bernoulliMeasure]
  simp only [mul_one, mul_zero, exp_zero]
  ring

/-- The moment-generating function of a real-valued binomial measure. -/
lemma mgf_id_map_cast_binomial (n : ℕ) (p : I) (t : ℝ) :
    mgf id Bin(ℝ, n, p) t =
      (1 + (p : ℝ) * (exp t - 1)) ^ n := by
  rw [mgf, integral_map_cast_binomial, ← Nat.range_succ_eq_Iic]
  simp only [id_eq, smul_eq_mul]
  rw [show 1 + (p : ℝ) * (exp t - 1) =
      (p : ℝ) * exp t + (1 - (p : ℝ)) by ring, add_pow]
  apply Finset.sum_congr rfl
  intro k _
  have hexp : exp (t * (k : ℝ)) = exp t ^ k := by
    rw [mul_comm, Real.exp_nat_mul]
  rw [hexp, mul_pow]
  ring

/-- The standard Poisson-type exponential envelope for the binomial MGF. -/
lemma mgf_id_map_cast_binomial_le_exp (n : ℕ) (p : I) (t : ℝ) :
    mgf id Bin(ℝ, n, p) t ≤
      exp ((n : ℝ) * (p : ℝ) * (exp t - 1)) := by
  rw [mgf_id_map_cast_binomial]
  have hbase_nonneg : 0 ≤ 1 + (p : ℝ) * (exp t - 1) := by
    rw [show 1 + (p : ℝ) * (exp t - 1) =
      (p : ℝ) * exp t + (1 - (p : ℝ)) by ring]
    exact add_nonneg
      (mul_nonneg (unitInterval.nonneg p) (Real.exp_nonneg t))
      (unitInterval.one_minus_nonneg p)
  have hbase_le : 1 + (p : ℝ) * (exp t - 1) ≤
      exp ((p : ℝ) * (exp t - 1)) := by
    simpa [add_comm] using Real.add_one_le_exp ((p : ℝ) * (exp t - 1))
  calc
    (1 + (p : ℝ) * (exp t - 1)) ^ n ≤
        exp ((p : ℝ) * (exp t - 1)) ^ n :=
      pow_le_pow_left₀ hbase_nonneg hbase_le n
    _ = exp ((n : ℝ) * ((p : ℝ) * (exp t - 1))) :=
      (Real.exp_nat_mul ((p : ℝ) * (exp t - 1)) n).symm
    _ = exp ((n : ℝ) * (p : ℝ) * (exp t - 1)) := by rw [mul_assoc]

end ProbabilityTheory
