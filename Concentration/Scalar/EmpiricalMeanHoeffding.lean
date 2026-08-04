import Concentration.Scalar.WeightedHoeffding

open MeasureTheory Real
open scoped NNReal

namespace ProbabilityTheory

variable {Ω : Type*} {mΩ : MeasurableSpace Ω} {μ : Measure Ω}

private lemma measure_empirical_mean_sub_integral_ge_le_of_iIndepFun_of_mem_Icc_varying
    {ι : Type*} {X : ι → Ω → ℝ} (h_indep : iIndepFun X μ)
    {a b : ι → ℝ} {s : Finset ι} (hs : s.Nonempty)
    (hX : ∀ i ∈ s, AEMeasurable (X i) μ)
    (hX_mem : ∀ i ∈ s, ∀ᵐ ω ∂μ, X i ω ∈ Set.Icc (a i) (b i))
    {ε : ℝ} (hε : 0 ≤ ε) :
    μ.real {ω | ε ≤ (1 / (s.card : ℝ)) * ∑ i ∈ s, (X i ω - μ[X i])} ≤
      exp (-2 * (s.card : ℝ) ^ 2 * ε ^ 2 / ∑ i ∈ s, (b i - a i) ^ 2) := by
  have hcard : (s.card : ℝ) ≠ 0 := by
    exact_mod_cast Finset.card_ne_zero.mpr hs
  have h := measure_weighted_sum_sub_integral_ge_le_of_iIndepFun_of_mem_Icc
    (w := fun _ ↦ 1 / (s.card : ℝ)) h_indep hX hX_mem hε
  have h_event :
      {ω | ε ≤ ∑ i ∈ s, (1 / (s.card : ℝ)) * (X i ω - μ[X i])} =
        {ω | ε ≤ (1 / (s.card : ℝ)) * ∑ i ∈ s, (X i ω - μ[X i])} := by
    ext ω
    simp only [Set.mem_setOf_eq, Finset.mul_sum]
  have h_denominator :
      (∑ i ∈ s, (1 / (s.card : ℝ)) ^ 2 * (b i - a i) ^ 2) =
        (1 / (s.card : ℝ)) ^ 2 * ∑ i ∈ s, (b i - a i) ^ 2 := by
    rw [Finset.mul_sum]
  have h_exponent :
      -2 * ε ^ 2 /
          ((1 / (s.card : ℝ)) ^ 2 * ∑ i ∈ s, (b i - a i) ^ 2) =
        -2 * (s.card : ℝ) ^ 2 * ε ^ 2 / ∑ i ∈ s, (b i - a i) ^ 2 := by
    by_cases hwidth : (∑ i ∈ s, (b i - a i) ^ 2) = 0
    · simp [hwidth]
    · field_simp [hcard, hwidth]
  rw [h_event, h_denominator, h_exponent] at h
  exact h

/-- The equal-range specialization of Hoeffding's empirical-mean inequality. -/
lemma measure_empirical_mean_sub_integral_ge_le_of_iIndepFun_of_mem_Icc_const
    {ι : Type*} {X : ι → Ω → ℝ} (h_indep : iIndepFun X μ)
    {a b : ℝ} {s : Finset ι} (hs : s.Nonempty)
    (hX : ∀ i ∈ s, AEMeasurable (X i) μ)
    (hX_mem : ∀ i ∈ s, ∀ᵐ ω ∂μ, X i ω ∈ Set.Icc a b)
    {ε : ℝ} (hε : 0 ≤ ε) :
    μ.real {ω | ε ≤ (1 / (s.card : ℝ)) * ∑ i ∈ s, (X i ω - μ[X i])} ≤
      exp (-2 * (s.card : ℝ) * ε ^ 2 / (b - a) ^ 2) := by
  have hcard : (s.card : ℝ) ≠ 0 := by
    exact_mod_cast Finset.card_ne_zero.mpr hs
  have h := measure_empirical_mean_sub_integral_ge_le_of_iIndepFun_of_mem_Icc_varying
    (a := fun _ ↦ a) (b := fun _ ↦ b) h_indep hs hX hX_mem hε
  have h_sum : (∑ _i ∈ s, (b - a) ^ 2) = (s.card : ℝ) * (b - a) ^ 2 := by
    simp
  have h_exponent :
      -2 * (s.card : ℝ) ^ 2 * ε ^ 2 / ((s.card : ℝ) * (b - a) ^ 2) =
        -2 * (s.card : ℝ) * ε ^ 2 / (b - a) ^ 2 := by
    by_cases hwidth : (b - a) ^ 2 = 0
    · simp [hwidth]
    · field_simp [hcard, hwidth]
  simpa only [h_sum, h_exponent] using h

/-- Hoeffding's inequality for the empirical mean of independent bounded random variables,
including its common-interval specialization. -/
lemma measure_empirical_mean_sub_integral_ge_le_of_iIndepFun_of_mem_Icc
    {ι : Type*} {X : ι → Ω → ℝ} (h_indep : iIndepFun X μ)
    {a b : ι → ℝ} {s : Finset ι} (hs : s.Nonempty)
    (hX : ∀ i ∈ s, AEMeasurable (X i) μ)
    (hX_mem : ∀ i ∈ s, ∀ᵐ ω ∂μ, X i ω ∈ Set.Icc (a i) (b i))
    {ε : ℝ} (hε : 0 ≤ ε) :
    (μ.real {ω | ε ≤ (1 / (s.card : ℝ)) * ∑ i ∈ s, (X i ω - μ[X i])} ≤
      exp (-2 * (s.card : ℝ) ^ 2 * ε ^ 2 / ∑ i ∈ s, (b i - a i) ^ 2)) ∧
      ∀ a₀ b₀ : ℝ,
        (∀ i ∈ s, ∀ᵐ ω ∂μ, X i ω ∈ Set.Icc a₀ b₀) →
          μ.real {ω | ε ≤ (1 / (s.card : ℝ)) * ∑ i ∈ s, (X i ω - μ[X i])} ≤
            exp (-2 * (s.card : ℝ) * ε ^ 2 / (b₀ - a₀) ^ 2) := by
  constructor
  · exact measure_empirical_mean_sub_integral_ge_le_of_iIndepFun_of_mem_Icc_varying
      h_indep hs hX hX_mem hε
  · intro a₀ b₀ hX_mem_const
    exact measure_empirical_mean_sub_integral_ge_le_of_iIndepFun_of_mem_Icc_const
      h_indep hs hX hX_mem_const hε

/-- Lower-tail Hoeffding inequality for the empirical mean of independent bounded random
variables. -/
lemma measure_empirical_mean_sub_integral_le_neg_le_of_iIndepFun_of_mem_Icc
    {ι : Type*} {X : ι → Ω → ℝ} (h_indep : iIndepFun X μ)
    {a b : ι → ℝ} {s : Finset ι} (hs : s.Nonempty)
    (hX : ∀ i ∈ s, AEMeasurable (X i) μ)
    (hX_mem : ∀ i ∈ s, ∀ᵐ ω ∂μ, X i ω ∈ Set.Icc (a i) (b i))
    {ε : ℝ} (hε : 0 ≤ ε) :
    μ.real {ω | (1 / (s.card : ℝ)) * ∑ i ∈ s, (X i ω - μ[X i]) ≤ -ε} ≤
      exp (-2 * (s.card : ℝ) ^ 2 * ε ^ 2 / ∑ i ∈ s, (b i - a i) ^ 2) := by
  have hcard : (s.card : ℝ) ≠ 0 := by
    exact_mod_cast Finset.card_ne_zero.mpr hs
  have h := measure_weighted_sum_sub_integral_le_neg_le_of_iIndepFun_of_mem_Icc
    (w := fun _ ↦ 1 / (s.card : ℝ)) h_indep hX hX_mem hε
  have h_event :
      {ω | (∑ i ∈ s, (1 / (s.card : ℝ)) * (X i ω - μ[X i])) ≤ -ε} =
        {ω | (1 / (s.card : ℝ)) * ∑ i ∈ s, (X i ω - μ[X i]) ≤ -ε} := by
    ext ω
    simp only [Set.mem_setOf_eq, Finset.mul_sum]
  have h_denominator :
      (∑ i ∈ s, (1 / (s.card : ℝ)) ^ 2 * (b i - a i) ^ 2) =
        (1 / (s.card : ℝ)) ^ 2 * ∑ i ∈ s, (b i - a i) ^ 2 := by
    rw [Finset.mul_sum]
  have h_exponent :
      -2 * ε ^ 2 /
          ((1 / (s.card : ℝ)) ^ 2 * ∑ i ∈ s, (b i - a i) ^ 2) =
        -2 * (s.card : ℝ) ^ 2 * ε ^ 2 / ∑ i ∈ s, (b i - a i) ^ 2 := by
    by_cases hwidth : (∑ i ∈ s, (b i - a i) ^ 2) = 0
    · simp [hwidth]
    · field_simp [hcard, hwidth]
  rw [h_event, h_denominator, h_exponent] at h
  exact h

/-- The equal-range specialization of the lower-tail empirical-mean Hoeffding inequality. -/
lemma measure_empirical_mean_sub_integral_le_neg_le_of_iIndepFun_of_mem_Icc_const
    {ι : Type*} {X : ι → Ω → ℝ} (h_indep : iIndepFun X μ)
    {a b : ℝ} {s : Finset ι} (hs : s.Nonempty)
    (hX : ∀ i ∈ s, AEMeasurable (X i) μ)
    (hX_mem : ∀ i ∈ s, ∀ᵐ ω ∂μ, X i ω ∈ Set.Icc a b)
    {ε : ℝ} (hε : 0 ≤ ε) :
    μ.real {ω | (1 / (s.card : ℝ)) * ∑ i ∈ s, (X i ω - μ[X i]) ≤ -ε} ≤
      exp (-2 * (s.card : ℝ) * ε ^ 2 / (b - a) ^ 2) := by
  have hcard : (s.card : ℝ) ≠ 0 := by
    exact_mod_cast Finset.card_ne_zero.mpr hs
  have h := measure_empirical_mean_sub_integral_le_neg_le_of_iIndepFun_of_mem_Icc
    (a := fun _ ↦ a) (b := fun _ ↦ b) h_indep hs hX hX_mem hε
  have h_sum : (∑ _i ∈ s, (b - a) ^ 2) = (s.card : ℝ) * (b - a) ^ 2 := by
    simp
  have h_exponent :
      -2 * (s.card : ℝ) ^ 2 * ε ^ 2 / ((s.card : ℝ) * (b - a) ^ 2) =
        -2 * (s.card : ℝ) * ε ^ 2 / (b - a) ^ 2 := by
    by_cases hwidth : (b - a) ^ 2 = 0
    · simp [hwidth]
    · field_simp [hcard, hwidth]
  simpa only [h_sum, h_exponent] using h

/-- Two-sided Hoeffding inequality for the empirical mean of independent bounded random
variables. -/
lemma measure_abs_empirical_mean_sub_integral_ge_le_of_iIndepFun_of_mem_Icc
    {ι : Type*} {X : ι → Ω → ℝ} (h_indep : iIndepFun X μ)
    {a b : ι → ℝ} {s : Finset ι} (hs : s.Nonempty)
    (hX : ∀ i ∈ s, AEMeasurable (X i) μ)
    (hX_mem : ∀ i ∈ s, ∀ᵐ ω ∂μ, X i ω ∈ Set.Icc (a i) (b i))
    {ε : ℝ} (hε : 0 ≤ ε) :
    μ.real {ω | ε ≤ |(1 / (s.card : ℝ)) * ∑ i ∈ s, (X i ω - μ[X i])|} ≤
      2 * exp (-2 * (s.card : ℝ) ^ 2 * ε ^ 2 / ∑ i ∈ s, (b i - a i) ^ 2) := by
  have hcard : (s.card : ℝ) ≠ 0 := by
    exact_mod_cast Finset.card_ne_zero.mpr hs
  have h := measure_abs_weighted_sum_sub_integral_ge_le_of_iIndepFun_of_mem_Icc
    (w := fun _ ↦ 1 / (s.card : ℝ)) h_indep hX hX_mem hε
  have h_event :
      {ω | ε ≤ |∑ i ∈ s, (1 / (s.card : ℝ)) * (X i ω - μ[X i])|} =
        {ω | ε ≤ |(1 / (s.card : ℝ)) * ∑ i ∈ s, (X i ω - μ[X i])|} := by
    ext ω
    simp only [Set.mem_setOf_eq, Finset.mul_sum]
  have h_denominator :
      (∑ i ∈ s, (1 / (s.card : ℝ)) ^ 2 * (b i - a i) ^ 2) =
        (1 / (s.card : ℝ)) ^ 2 * ∑ i ∈ s, (b i - a i) ^ 2 := by
    rw [Finset.mul_sum]
  have h_exponent :
      -2 * ε ^ 2 /
          ((1 / (s.card : ℝ)) ^ 2 * ∑ i ∈ s, (b i - a i) ^ 2) =
        -2 * (s.card : ℝ) ^ 2 * ε ^ 2 / ∑ i ∈ s, (b i - a i) ^ 2 := by
    by_cases hwidth : (∑ i ∈ s, (b i - a i) ^ 2) = 0
    · simp [hwidth]
    · field_simp [hcard, hwidth]
  rw [h_event, h_denominator, h_exponent] at h
  exact h

/-- The equal-range specialization of the two-sided empirical-mean Hoeffding inequality. -/
lemma measure_abs_empirical_mean_sub_integral_ge_le_of_iIndepFun_of_mem_Icc_const
    {ι : Type*} {X : ι → Ω → ℝ} (h_indep : iIndepFun X μ)
    {a b : ℝ} {s : Finset ι} (hs : s.Nonempty)
    (hX : ∀ i ∈ s, AEMeasurable (X i) μ)
    (hX_mem : ∀ i ∈ s, ∀ᵐ ω ∂μ, X i ω ∈ Set.Icc a b)
    {ε : ℝ} (hε : 0 ≤ ε) :
    μ.real {ω | ε ≤ |(1 / (s.card : ℝ)) * ∑ i ∈ s, (X i ω - μ[X i])|} ≤
      2 * exp (-2 * (s.card : ℝ) * ε ^ 2 / (b - a) ^ 2) := by
  have hcard : (s.card : ℝ) ≠ 0 := by
    exact_mod_cast Finset.card_ne_zero.mpr hs
  have h := measure_abs_empirical_mean_sub_integral_ge_le_of_iIndepFun_of_mem_Icc
    (a := fun _ ↦ a) (b := fun _ ↦ b) h_indep hs hX hX_mem hε
  have h_sum : (∑ _i ∈ s, (b - a) ^ 2) = (s.card : ℝ) * (b - a) ^ 2 := by
    simp
  have h_exponent :
      -2 * (s.card : ℝ) ^ 2 * ε ^ 2 / ((s.card : ℝ) * (b - a) ^ 2) =
        -2 * (s.card : ℝ) * ε ^ 2 / (b - a) ^ 2 := by
    by_cases hwidth : (b - a) ^ 2 = 0
    · simp [hwidth]
    · field_simp [hcard, hwidth]
  simpa only [h_sum, h_exponent] using h

end ProbabilityTheory
