import Concentration.Scalar.BoundedHoeffding

open MeasureTheory Real
open scoped NNReal

namespace ProbabilityTheory

variable {Ω : Type*} {mΩ : MeasurableSpace Ω} {μ : Measure Ω}

/-- Hoeffding's inequality for a weighted finite sum of independent bounded random variables. -/
lemma measure_weighted_sum_sub_integral_ge_le_of_iIndepFun_of_mem_Icc
    {ι : Type*} {X : ι → Ω → ℝ} (h_indep : iIndepFun X μ)
    {a b w : ι → ℝ} {s : Finset ι}
    (hX : ∀ i ∈ s, AEMeasurable (X i) μ)
    (hX_mem : ∀ i ∈ s, ∀ᵐ ω ∂μ, X i ω ∈ Set.Icc (a i) (b i))
    {ε : ℝ} (hε : 0 ≤ ε) :
    μ.real {ω | ε ≤ ∑ i ∈ s, w i * (X i ω - μ[X i])} ≤
      exp (-2 * ε ^ 2 / ∑ i ∈ s, w i ^ 2 * (b i - a i) ^ 2) := by
  let Y : ι → Ω → ℝ := fun i ω ↦ w i * X i ω
  have hY_indep : iIndepFun Y μ := by
    change iIndepFun (fun i ↦ (fun x ↦ w i * x) ∘ X i) μ
    exact h_indep.comp (fun i x ↦ w i * x) (fun _ ↦ by fun_prop)
  have hY : ∀ i ∈ s, AEMeasurable (Y i) μ := by
    intro i hi
    simpa only [Y] using (hX i hi).const_mul (w i)
  have hY_mem :
      ∀ i ∈ s, ∀ᵐ ω ∂μ,
        Y i ω ∈ Set.Icc (min (w i * a i) (w i * b i))
          (max (w i * a i) (w i * b i)) := by
    intro i hi
    filter_upwards [hX_mem i hi] with ω hω
    have hab : a i ≤ b i := hω.1.trans hω.2
    rcases le_total 0 (w i) with hw | hw
    · have hwab : w i * a i ≤ w i * b i := mul_le_mul_of_nonneg_left hab hw
      rw [min_eq_left hwab, max_eq_right hwab]
      exact ⟨mul_le_mul_of_nonneg_left hω.1 hw, mul_le_mul_of_nonneg_left hω.2 hw⟩
    · have hwab : w i * b i ≤ w i * a i := mul_le_mul_of_nonpos_left hab hw
      rw [min_eq_right hwab, max_eq_left hwab]
      exact ⟨mul_le_mul_of_nonpos_left hω.2 hw, mul_le_mul_of_nonpos_left hω.1 hw⟩
  have h_center (ω : Ω) :
      ∑ i ∈ s, (Y i ω - μ[Y i]) =
        ∑ i ∈ s, w i * (X i ω - μ[X i]) := by
    apply Finset.sum_congr rfl
    intro i hi
    simp only [Y]
    rw [integral_const_mul]
    ring
  have h_event :
      {ω | ε ≤ ∑ i ∈ s, (Y i ω - μ[Y i])} =
        {ω | ε ≤ ∑ i ∈ s, w i * (X i ω - μ[X i])} := by
    ext ω
    simp only [Set.mem_setOf_eq]
    rw [h_center ω]
  have h_width (i : ι) :
      (max (w i * a i) (w i * b i) - min (w i * a i) (w i * b i)) ^ 2 =
        w i ^ 2 * (b i - a i) ^ 2 := by
    rw [max_sub_min_eq_abs, ← mul_sub]
    simp only [mul_pow, sq_abs]
  rw [← h_event, ← Finset.sum_congr rfl (fun i _ ↦ h_width i)]
  exact measure_sum_sub_integral_ge_le_of_iIndepFun_of_mem_Icc hY_indep hY hY_mem hε

end ProbabilityTheory
