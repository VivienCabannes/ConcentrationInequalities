import Mathlib.Probability.Moments.SubGaussian

open MeasureTheory Real
open scoped NNReal

namespace ProbabilityTheory

namespace Kernel.HasSubgaussianMGF

variable {Ω Ω' : Type*} {mΩ : MeasurableSpace Ω} {mΩ' : MeasurableSpace Ω'}
  {ν : Measure Ω'} {κ : Kernel Ω' Ω} {X : Ω → ℝ} {c : ℝ≥0}

/-- Two-sided tail bound for a kernel with a sub-Gaussian MGF. -/
lemma measure_abs_ge_le (h : HasSubgaussianMGF X c κ ν) {ε : ℝ} (hε : 0 ≤ ε) :
    ∀ᵐ ω' ∂ν, (κ ω').real {ω | ε ≤ |X ω|} ≤ 2 * exp (-ε ^ 2 / (2 * c)) := by
  filter_upwards [h.measure_ge_le hε, h.neg.measure_ge_le hε] with ω' hX hneg
  rw [show {ω | ε ≤ |X ω|} = {ω | ε ≤ X ω} ∪ {ω | ε ≤ -X ω} by
    ext ω
    change ε ≤ |X ω| ↔ ε ≤ X ω ∨ ε ≤ -X ω
    exact le_abs]
  calc
    _ ≤ (κ ω').real {ω | ε ≤ X ω} + (κ ω').real {ω | ε ≤ -X ω} :=
      measureReal_union_le _ _
    _ ≤ exp (-ε ^ 2 / (2 * c)) + exp (-ε ^ 2 / (2 * c)) :=
      add_le_add hX hneg
    _ = 2 * exp (-ε ^ 2 / (2 * c)) := by ring

end Kernel.HasSubgaussianMGF

namespace HasSubgaussianMGF

variable {Ω : Type*} {mΩ : MeasurableSpace Ω} {μ : Measure Ω}
  {X : Ω → ℝ} {c : ℝ≥0}

/-- Two-sided tail bound for a random variable with a sub-Gaussian MGF. -/
lemma measure_abs_ge_le (h : HasSubgaussianMGF X c μ) {ε : ℝ} (hε : 0 ≤ ε) :
    μ.real {ω | ε ≤ |X ω|} ≤ 2 * exp (-ε ^ 2 / (2 * c)) := by
  rw [HasSubgaussianMGF_iff_kernel] at h
  simpa using h.measure_abs_ge_le hε

end HasSubgaussianMGF

end ProbabilityTheory
