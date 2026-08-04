import Concentration.Scalar.TwoSidedSubgaussian

open MeasureTheory Real
open scoped NNReal

namespace ProbabilityTheory.HasSubgaussianMGF

variable {Ω ι : Type*} {mΩ : MeasurableSpace Ω} {μ : Measure Ω}

/-- A union bound for the maximum absolute value of finitely many sub-Gaussian variables,
including the simplification when their parameters agree. -/
lemma measure_finset_sup_abs_ge_le
    {X : ι → Ω → ℝ} {c : ι → ℝ≥0} {s : Finset ι} (hs : s.Nonempty)
    (hX : ∀ i ∈ s, HasSubgaussianMGF (X i) (c i) μ)
    {ε : ℝ} (hε : 0 ≤ ε) :
    (μ.real {ω | ε ≤ s.sup' hs (fun i ↦ |X i ω|)} ≤
      ∑ i ∈ s, 2 * exp (-ε ^ 2 / (2 * c i))) ∧
      ∀ c₀ : ℝ≥0, (∀ i ∈ s, c i = c₀) →
        μ.real {ω | ε ≤ s.sup' hs (fun i ↦ |X i ω|)} ≤
          2 * (s.card : ℝ) * exp (-ε ^ 2 / (2 * c₀)) := by
  have h_event :
      {ω | ε ≤ s.sup' hs (fun i ↦ |X i ω|)} =
        ⋃ i ∈ s, {ω | ε ≤ |X i ω|} := by
    ext ω
    change (ε ≤ s.sup' hs fun i ↦ |X i ω|) ↔ _
    rw [Finset.le_sup'_iff hs]
    simp only [Set.mem_iUnion, Set.mem_setOf_eq]
    constructor
    · rintro ⟨i, hi, hXi⟩
      exact ⟨i, hi, hXi⟩
    · rintro ⟨i, hi, hXi⟩
      exact ⟨i, hi, hXi⟩
  have h_general :
      μ.real {ω | ε ≤ s.sup' hs (fun i ↦ |X i ω|)} ≤
        ∑ i ∈ s, 2 * exp (-ε ^ 2 / (2 * c i)) := by
    rw [h_event]
    calc
      μ.real (⋃ i ∈ s, {ω | ε ≤ |X i ω|}) ≤
          ∑ i ∈ s, μ.real {ω | ε ≤ |X i ω|} :=
        measureReal_biUnion_finset_le s fun i ↦ {ω | ε ≤ |X i ω|}
      _ ≤ ∑ i ∈ s, 2 * exp (-ε ^ 2 / (2 * c i)) := by
        exact Finset.sum_le_sum fun i hi ↦ (hX i hi).measure_abs_ge_le hε
  refine ⟨h_general, ?_⟩
  intro c₀ hc
  calc
    μ.real {ω | ε ≤ s.sup' hs (fun i ↦ |X i ω|)} ≤
        ∑ i ∈ s, 2 * exp (-ε ^ 2 / (2 * c i)) := h_general
    _ = ∑ i ∈ s, 2 * exp (-ε ^ 2 / (2 * c₀)) := by
      apply Finset.sum_congr rfl
      intro i hi
      rw [hc i hi]
    _ = 2 * (s.card : ℝ) * exp (-ε ^ 2 / (2 * c₀)) := by
      simp only [Finset.sum_const, nsmul_eq_mul]
      ring

end ProbabilityTheory.HasSubgaussianMGF
