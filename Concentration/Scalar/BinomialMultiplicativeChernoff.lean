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

/-- A quadratic lower bound for the Bennett rate at `1 - δ` when `0 ≤ δ ≤ 1`. -/
lemma sq_div_two_le_klFun_one_sub {δ : ℝ} (hδ : 0 ≤ δ) (hδ_le_one : δ ≤ 1) :
    δ ^ 2 / 2 ≤ klFun (1 - δ) := by
  let f : ℝ → ℝ := fun x ↦ klFun x - (1 - x) ^ 2 / 2
  have hderiv : ∀ x ∈ Set.Ioo (0 : ℝ) 1,
      HasDerivAt f (log x + (1 - x)) x := by
    intro x hx
    dsimp [f]
    convert! (hasDerivAt_klFun hx.1.ne').sub
      ((((hasDerivAt_const x 1).sub (hasDerivAt_id x)).pow 2).div_const 2) using 1
    all_goals simp only [Pi.sub_apply, id_eq]
    all_goals ring
  have hf_cont : Continuous f := by
    dsimp [f]
    fun_prop
  have hf_anti : AntitoneOn f (Set.Icc 0 1) := by
    apply antitoneOn_of_hasDerivWithinAt_nonpos
      (convex_Icc (0 : ℝ) 1) hf_cont.continuousOn
    · intro x hx
      rw [interior_Icc] at hx
      exact (hderiv x hx).hasDerivWithinAt
    · intro x hx
      rw [interior_Icc] at hx
      have hlog := Real.log_le_sub_one_of_pos hx.1
      linarith
  have h := hf_anti
    (show 1 - δ ∈ Set.Icc (0 : ℝ) 1 by constructor <;> linarith [hδ_le_one])
    (show (1 : ℝ) ∈ Set.Icc 0 1 by simp)
    (by linarith : 1 - δ ≤ 1)
  simpa [f, klFun_one] using h

end InformationTheory

namespace ProbabilityTheory

private lemma measure_map_cast_binomial_le_zero_le_exp_neg_mean (n : ℕ) (p : I) :
    Bin(ℝ, n, p).real {x | x ≤ 0} ≤ exp (-(n : ℝ) * (p : ℝ)) := by
  have hzero : Bin(ℝ, n, p).real {x | x ≤ 0} = (1 - (p : ℝ)) ^ n := by
    change (Bin(n, p).map (Nat.cast : ℕ → ℝ)).real (Set.Iic 0) = _
    rw [map_measureReal_apply (by fun_prop) measurableSet_Iic]
    have hpre : (Nat.cast : ℕ → ℝ) ⁻¹' Set.Iic 0 = {0} := by
      ext k
      simp
    rw [hpre, binomial_real_zero]
  rw [hzero]
  calc
    (1 - (p : ℝ)) ^ n ≤ exp (-(p : ℝ)) ^ n :=
      pow_le_pow_left₀ (unitInterval.one_minus_nonneg p)
        (Real.one_sub_le_exp_neg (p : ℝ)) n
    _ = exp ((n : ℝ) * (-(p : ℝ))) :=
      (Real.exp_nat_mul (-(p : ℝ)) n).symm
    _ = exp (-(n : ℝ) * (p : ℝ)) := by simp only [mul_neg, neg_mul]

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

/-- The lower multiplicative Chernoff bound for a binomial measure when `0 ≤ δ ≤ 1`. -/
lemma measure_map_cast_binomial_le_le_exp_neg_mul_klFun
    (n : ℕ) (p : I) {δ : ℝ} (hδ : 0 ≤ δ) (hδ_le_one : δ ≤ 1) :
    Bin(ℝ, n, p).real
        {x | x ≤ (1 - δ) * (n : ℝ) * (p : ℝ)} ≤
      exp (-(n : ℝ) * (p : ℝ) * klFun (1 - δ)) := by
  by_cases hδ_eq : δ = 1
  · subst δ
    simpa [klFun_zero] using measure_map_cast_binomial_le_zero_le_exp_neg_mean n p
  · have hδ_lt : δ < 1 := lt_of_le_of_ne hδ_le_one hδ_eq
    let t := log (1 - δ)
    have ht : t ≤ 0 := by
      dsimp [t]
      exact Real.log_nonpos (by linarith) (by linarith)
    have h_int : Integrable (fun x : ℝ ↦ exp (t * id x)) Bin(ℝ, n, p) :=
      integrable_map_cast_binomial (R := ℝ) (n := n) (p := p) _
    calc
      Bin(ℝ, n, p).real
          {x | x ≤ (1 - δ) * (n : ℝ) * (p : ℝ)} ≤
          exp (-t * ((1 - δ) * (n : ℝ) * (p : ℝ))) *
            mgf id Bin(ℝ, n, p) t :=
        measure_le_le_exp_mul_mgf
          (X := (id : ℝ → ℝ)) (μ := Bin(ℝ, n, p)) (t := t) _ ht h_int
      _ ≤ exp (-t * ((1 - δ) * (n : ℝ) * (p : ℝ))) *
          exp ((n : ℝ) * (p : ℝ) * (exp t - 1)) :=
        mul_le_mul_of_nonneg_left
          (mgf_id_map_cast_binomial_le_exp n p t) (Real.exp_nonneg _)
      _ = exp (-(n : ℝ) * (p : ℝ) * klFun (1 - δ)) := by
        rw [← Real.exp_add]
        congr 1
        dsimp [t]
        rw [Real.exp_log (by linarith : 0 < 1 - δ), klFun_apply]
        ring

/-- The quadratic lower multiplicative Chernoff bound for a binomial measure when `0 ≤ δ ≤ 1`. -/
lemma measure_map_cast_binomial_le_le_exp_neg_mul_sq_div_two
    (n : ℕ) (p : I) {δ : ℝ} (hδ : 0 ≤ δ) (hδ_le_one : δ ≤ 1) :
    Bin(ℝ, n, p).real
        {x | x ≤ (1 - δ) * (n : ℝ) * (p : ℝ)} ≤
      exp (-(n : ℝ) * (p : ℝ) * δ ^ 2 / 2) := by
  have hmean : 0 ≤ (n : ℝ) * (p : ℝ) :=
    mul_nonneg (Nat.cast_nonneg n) (unitInterval.nonneg p)
  calc
    Bin(ℝ, n, p).real
        {x | x ≤ (1 - δ) * (n : ℝ) * (p : ℝ)} ≤
        exp (-(n : ℝ) * (p : ℝ) * klFun (1 - δ)) :=
      measure_map_cast_binomial_le_le_exp_neg_mul_klFun n p hδ hδ_le_one
    _ ≤ exp (-((n : ℝ) * (p : ℝ)) * (δ ^ 2 / 2)) :=
      Real.exp_le_exp.mpr <| by
        have hrate := neg_le_neg <|
          mul_le_mul_of_nonneg_left (sq_div_two_le_klFun_one_sub hδ hδ_le_one) hmean
        simpa only [neg_mul, mul_assoc] using hrate
    _ = exp (-(n : ℝ) * (p : ℝ) * δ ^ 2 / 2) := by
      simp only [div_eq_mul_inv, neg_mul, mul_assoc]

/-- The lower multiplicative bound for a binomial random variable when `0 ≤ δ ≤ 1`. -/
lemma HasLaw.measure_le_le_exp_neg_mul_klFun_map_cast_binomial
    {Ω : Type*} {mΩ : MeasurableSpace Ω} {P : Measure Ω} {X : Ω → ℝ}
    {n : ℕ} {p : I} (hX : HasLaw X Bin(ℝ, n, p) P)
    {δ : ℝ} (hδ : 0 ≤ δ) (hδ_le_one : δ ≤ 1) :
    P.real {ω | X ω ≤ (1 - δ) * (n : ℝ) * (p : ℝ)} ≤
      exp (-(n : ℝ) * (p : ℝ) * klFun (1 - δ)) := by
  calc
    P.real {ω | X ω ≤ (1 - δ) * (n : ℝ) * (p : ℝ)} =
        Bin(ℝ, n, p).real
          {x | x ≤ (1 - δ) * (n : ℝ) * (p : ℝ)} :=
      hX.measureReal_eq measurableSet_Iic
    _ ≤ exp (-(n : ℝ) * (p : ℝ) * klFun (1 - δ)) :=
      measure_map_cast_binomial_le_le_exp_neg_mul_klFun n p hδ hδ_le_one

/-- The quadratic lower bound for a binomial random variable when `0 ≤ δ ≤ 1`. -/
lemma HasLaw.measure_le_le_exp_neg_mul_sq_div_two_map_cast_binomial
    {Ω : Type*} {mΩ : MeasurableSpace Ω} {P : Measure Ω} {X : Ω → ℝ}
    {n : ℕ} {p : I} (hX : HasLaw X Bin(ℝ, n, p) P)
    {δ : ℝ} (hδ : 0 ≤ δ) (hδ_le_one : δ ≤ 1) :
    P.real {ω | X ω ≤ (1 - δ) * (n : ℝ) * (p : ℝ)} ≤
      exp (-(n : ℝ) * (p : ℝ) * δ ^ 2 / 2) := by
  calc
    P.real {ω | X ω ≤ (1 - δ) * (n : ℝ) * (p : ℝ)} =
        Bin(ℝ, n, p).real
          {x | x ≤ (1 - δ) * (n : ℝ) * (p : ℝ)} :=
      hX.measureReal_eq measurableSet_Iic
    _ ≤ exp (-(n : ℝ) * (p : ℝ) * δ ^ 2 / 2) :=
      measure_map_cast_binomial_le_le_exp_neg_mul_sq_div_two n p hδ hδ_le_one

end ProbabilityTheory
