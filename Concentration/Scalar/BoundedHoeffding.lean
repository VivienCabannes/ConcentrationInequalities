import Mathlib.Probability.Moments.SubGaussian

open MeasureTheory Real
open scoped NNReal

namespace ProbabilityTheory

variable {Ω : Type*} {mΩ : MeasurableSpace Ω} {μ : Measure Ω}

/-- Hoeffding's inequality for a finite sum of independent bounded random variables. -/
lemma measure_sum_sub_integral_ge_le_of_iIndepFun_of_mem_Icc
    {ι : Type*} {X : ι → Ω → ℝ} (h_indep : iIndepFun X μ)
    {a b : ι → ℝ} {s : Finset ι}
    (hX : ∀ i ∈ s, AEMeasurable (X i) μ)
    (hX_mem : ∀ i ∈ s, ∀ᵐ ω ∂μ, X i ω ∈ Set.Icc (a i) (b i))
    {ε : ℝ} (hε : 0 ≤ ε) :
    μ.real {ω | ε ≤ ∑ i ∈ s, (X i ω - μ[X i])} ≤
      exp (-2 * ε ^ 2 / ∑ i ∈ s, (b i - a i) ^ 2) := by
  letI := h_indep.isProbabilityMeasure
  have h_indep' : iIndepFun (fun i ↦ (fun x ↦ x - μ[X i]) ∘ X i) μ :=
    h_indep.comp (fun i x ↦ x - μ[X i]) (fun _ ↦ by fun_prop)
  have h := HasSubgaussianMGF.measure_sum_ge_le_of_iIndepFun h_indep'
    (fun i hi ↦ hasSubgaussianMGF_of_mem_Icc (hX i hi) (hX_mem i hi)) hε
  convert h using 1
  congr 1
  push_cast
  simp only [Real.norm_eq_abs, div_pow, sq_abs]
  rw [← Finset.sum_div]
  ring_nf

end ProbabilityTheory
