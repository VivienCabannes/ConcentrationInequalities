import Concentration.Scalar.BernoulliBinomialMGF
import Mathlib.InformationTheory.KullbackLeibler.KLFun

open InformationTheory MeasureTheory Real
open scoped ProbabilityTheory unitInterval

namespace InformationTheory

/-- A quadratic lower bound for the Bennett rate at `1 + δ`. -/
lemma sq_div_two_add_le_klFun_one_add {δ : ℝ} (hδ : 0 ≤ δ) :
    δ ^ 2 / (2 + δ) ≤ klFun (1 + δ) := by
  have hden : 0 < δ + 2 := by linarith
  have hlog : 2 * δ / (δ + 2) ≤ log (1 + δ) :=
    Real.le_log_one_add_of_nonneg hδ
  have hlog' : 2 * δ ≤ log (1 + δ) * (δ + 2) :=
    (div_le_iff₀ hden).mp hlog
  have hscaled : (1 + δ) * (2 * δ) ≤
      (1 + δ) * (log (1 + δ) * (δ + 2)) :=
    mul_le_mul_of_nonneg_left hlog' (by linarith)
  rw [klFun_apply]
  apply (div_le_iff₀ (by linarith : 0 < 2 + δ)).2
  nlinarith [hscaled]

end InformationTheory

namespace ProbabilityTheory

/-- The upper multiplicative Chernoff bound for the canonical real-valued binomial measure. -/
lemma measure_map_cast_binomial_ge_le_exp_neg_mul_klFun
    (n : ℕ) (p : I) {δ : ℝ} (hδ : 0 ≤ δ) :
    Bin(ℝ, n, p).real
        {x | (1 + δ) * (n : ℝ) * (p : ℝ) ≤ x} ≤
      exp (-(n : ℝ) * (p : ℝ) * klFun (1 + δ)) := by
  let t := log (1 + δ)
  have ht : 0 ≤ t := by
    dsimp [t]
    exact Real.log_nonneg (by linarith)
  have h_int : Integrable (fun x : ℝ ↦ exp (t * id x)) Bin(ℝ, n, p) :=
    integrable_map_cast_binomial (R := ℝ) (n := n) (p := p) _
  calc
    Bin(ℝ, n, p).real
        {x | (1 + δ) * (n : ℝ) * (p : ℝ) ≤ x} ≤
        exp (-t * ((1 + δ) * (n : ℝ) * (p : ℝ))) *
          mgf id Bin(ℝ, n, p) t :=
      measure_ge_le_exp_mul_mgf
        (X := (id : ℝ → ℝ)) (μ := Bin(ℝ, n, p)) (t := t) _ ht h_int
    _ ≤ exp (-t * ((1 + δ) * (n : ℝ) * (p : ℝ))) *
        exp ((n : ℝ) * (p : ℝ) * (exp t - 1)) :=
      mul_le_mul_of_nonneg_left
        (mgf_id_map_cast_binomial_le_exp n p t) (Real.exp_nonneg _)
    _ = exp (-(n : ℝ) * (p : ℝ) * klFun (1 + δ)) := by
      rw [← Real.exp_add]
      congr 1
      dsimp [t]
      rw [Real.exp_log (by linarith : 0 < 1 + δ), klFun_apply]
      ring

/-- The standard quadratic upper multiplicative Chernoff bound for a binomial measure. -/
lemma measure_map_cast_binomial_ge_le_exp_neg_mul_sq_div_two_add
    (n : ℕ) (p : I) {δ : ℝ} (hδ : 0 ≤ δ) :
    Bin(ℝ, n, p).real
        {x | (1 + δ) * (n : ℝ) * (p : ℝ) ≤ x} ≤
      exp (-(n : ℝ) * (p : ℝ) * δ ^ 2 / (2 + δ)) := by
  have hmean : 0 ≤ (n : ℝ) * (p : ℝ) :=
    mul_nonneg (Nat.cast_nonneg n) (unitInterval.nonneg p)
  calc
    Bin(ℝ, n, p).real
        {x | (1 + δ) * (n : ℝ) * (p : ℝ) ≤ x} ≤
        exp (-(n : ℝ) * (p : ℝ) * klFun (1 + δ)) :=
      measure_map_cast_binomial_ge_le_exp_neg_mul_klFun n p hδ
    _ ≤ exp (-((n : ℝ) * (p : ℝ)) * (δ ^ 2 / (2 + δ))) :=
      Real.exp_le_exp.mpr <| by
        have hrate := neg_le_neg <|
          mul_le_mul_of_nonneg_left (sq_div_two_add_le_klFun_one_add hδ) hmean
        simpa only [neg_mul, mul_assoc] using hrate
    _ = exp (-(n : ℝ) * (p : ℝ) * δ ^ 2 / (2 + δ)) := by
      simp only [div_eq_mul_inv, neg_mul, mul_assoc]

/-- The upper multiplicative Chernoff bound for any random variable with binomial law. -/
lemma HasLaw.measure_ge_le_exp_neg_mul_klFun_map_cast_binomial
    {Ω : Type*} {mΩ : MeasurableSpace Ω} {P : Measure Ω} {X : Ω → ℝ}
    {n : ℕ} {p : I} (hX : HasLaw X Bin(ℝ, n, p) P)
    {δ : ℝ} (hδ : 0 ≤ δ) :
    P.real {ω | (1 + δ) * (n : ℝ) * (p : ℝ) ≤ X ω} ≤
      exp (-(n : ℝ) * (p : ℝ) * klFun (1 + δ)) := by
  calc
    P.real {ω | (1 + δ) * (n : ℝ) * (p : ℝ) ≤ X ω} =
        Bin(ℝ, n, p).real
          {x | (1 + δ) * (n : ℝ) * (p : ℝ) ≤ x} :=
      hX.measureReal_eq measurableSet_Ici
    _ ≤ exp (-(n : ℝ) * (p : ℝ) * klFun (1 + δ)) :=
      measure_map_cast_binomial_ge_le_exp_neg_mul_klFun n p hδ

/-- The quadratic upper multiplicative Chernoff bound for any random variable with binomial law. -/
lemma HasLaw.measure_ge_le_exp_neg_mul_sq_div_two_add_map_cast_binomial
    {Ω : Type*} {mΩ : MeasurableSpace Ω} {P : Measure Ω} {X : Ω → ℝ}
    {n : ℕ} {p : I} (hX : HasLaw X Bin(ℝ, n, p) P)
    {δ : ℝ} (hδ : 0 ≤ δ) :
    P.real {ω | (1 + δ) * (n : ℝ) * (p : ℝ) ≤ X ω} ≤
      exp (-(n : ℝ) * (p : ℝ) * δ ^ 2 / (2 + δ)) := by
  calc
    P.real {ω | (1 + δ) * (n : ℝ) * (p : ℝ) ≤ X ω} =
        Bin(ℝ, n, p).real
          {x | (1 + δ) * (n : ℝ) * (p : ℝ) ≤ x} :=
      hX.measureReal_eq measurableSet_Ici
    _ ≤ exp (-(n : ℝ) * (p : ℝ) * δ ^ 2 / (2 + δ)) :=
      measure_map_cast_binomial_ge_le_exp_neg_mul_sq_div_two_add n p hδ

end ProbabilityTheory
