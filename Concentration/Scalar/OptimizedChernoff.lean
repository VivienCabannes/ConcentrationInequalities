import Mathlib.Probability.Moments.Basic

open MeasureTheory Real
open scoped NNReal

namespace ProbabilityTheory

variable {Ω : Type*} {mΩ : MeasurableSpace Ω} {μ : Measure Ω} {X : Ω → ℝ}

/-- The upper-tail Chernoff bound optimized over a nonempty set of admissible
nonnegative tilts, using a supplied CGF envelope on that set. -/
lemma measure_ge_le_iInf_exp_of_cgf_le_on [IsFiniteMeasure μ] (ε : ℝ)
    (T : Set ℝ) (hT : T.Nonempty) (ψ : ℝ → ℝ)
    (hT_nonneg : ∀ t ∈ T, 0 ≤ t)
    (h_int : ∀ t ∈ T, Integrable (fun ω ↦ exp (t * X ω)) μ)
    (h_cgf : ∀ t ∈ T, cgf X μ t ≤ ψ t) :
    μ.real {ω | ε ≤ X ω} ≤
      ⨅ t : T, exp (-(t : ℝ) * ε + ψ t) := by
  rcases hT with ⟨t₀, ht₀⟩
  letI : Nonempty T := ⟨⟨t₀, ht₀⟩⟩
  refine le_ciInf fun t ↦ ?_
  exact (measure_ge_le_exp_cgf ε (hT_nonneg t t.2) (h_int t t.2)).trans
    (Real.exp_le_exp.mpr (add_le_add_right (h_cgf t t.2) _))

/-- The lower-tail Chernoff bound optimized over a nonempty set of admissible
nonpositive tilts, using a supplied CGF envelope on that set. -/
lemma measure_le_le_iInf_exp_of_cgf_le_on [IsFiniteMeasure μ] (ε : ℝ)
    (T : Set ℝ) (hT : T.Nonempty) (ψ : ℝ → ℝ)
    (hT_nonpos : ∀ t ∈ T, t ≤ 0)
    (h_int : ∀ t ∈ T, Integrable (fun ω ↦ exp (t * X ω)) μ)
    (h_cgf : ∀ t ∈ T, cgf X μ t ≤ ψ t) :
    μ.real {ω | X ω ≤ ε} ≤
      ⨅ t : T, exp (-(t : ℝ) * ε + ψ t) := by
  rcases hT with ⟨t₀, ht₀⟩
  letI : Nonempty T := ⟨⟨t₀, ht₀⟩⟩
  refine le_ciInf fun t ↦ ?_
  exact (measure_le_le_exp_cgf ε (hT_nonpos t t.2) (h_int t t.2)).trans
    (Real.exp_le_exp.mpr (add_le_add_right (h_cgf t t.2) _))

/-- The upper-tail Chernoff bound optimized over all nonnegative exponential tilts. -/
lemma measure_ge_le_iInf_exp_cgf [IsFiniteMeasure μ] (ε : ℝ)
    (h_int : ∀ t : ℝ≥0, Integrable (fun ω ↦ exp ((t : ℝ) * X ω)) μ) :
    μ.real {ω | ε ≤ X ω} ≤
      ⨅ t : ℝ≥0, exp (-(t : ℝ) * ε + cgf X μ t) := by
  refine le_ciInf fun t ↦ ?_
  exact measure_ge_le_exp_cgf ε t.2 (h_int t)

/-- The optimized upper-tail Chernoff bound from a supplied CGF envelope on
nonnegative tilts. -/
lemma measure_ge_le_iInf_exp_of_cgf_le [IsFiniteMeasure μ] (ε : ℝ) (ψ : ℝ≥0 → ℝ)
    (h_int : ∀ t : ℝ≥0, Integrable (fun ω ↦ exp ((t : ℝ) * X ω)) μ)
    (h_cgf : ∀ t : ℝ≥0, cgf X μ t ≤ ψ t) :
    μ.real {ω | ε ≤ X ω} ≤
      ⨅ t : ℝ≥0, exp (-(t : ℝ) * ε + ψ t) := by
  refine le_ciInf fun t ↦ ?_
  exact (measure_ge_le_exp_cgf ε t.2 (h_int t)).trans
    (Real.exp_le_exp.mpr (add_le_add_right (h_cgf t) _))

/-- The lower-tail Chernoff bound optimized over all nonpositive exponential
tilts, parametrized by their nonnegative magnitudes. -/
lemma measure_le_le_iInf_exp_cgf [IsFiniteMeasure μ] (ε : ℝ)
    (h_int : ∀ t : ℝ≥0, Integrable (fun ω ↦ exp (-(t : ℝ) * X ω)) μ) :
    μ.real {ω | X ω ≤ ε} ≤
      ⨅ t : ℝ≥0, exp ((t : ℝ) * ε + cgf X μ (-(t : ℝ))) := by
  refine le_ciInf fun t ↦ ?_
  calc
    μ.real {ω | X ω ≤ ε} ≤
        exp (-(-(t : ℝ)) * ε + cgf X μ (-(t : ℝ))) :=
      measure_le_le_exp_cgf ε (neg_nonpos.mpr t.2) (h_int t)
    _ = exp ((t : ℝ) * ε + cgf X μ (-(t : ℝ))) := by rw [neg_neg]

/-- The optimized lower-tail Chernoff bound from a supplied CGF envelope on
nonpositive tilts. -/
lemma measure_le_le_iInf_exp_of_cgf_neg_le [IsFiniteMeasure μ] (ε : ℝ)
    (ψ : ℝ≥0 → ℝ)
    (h_int : ∀ t : ℝ≥0, Integrable (fun ω ↦ exp (-(t : ℝ) * X ω)) μ)
    (h_cgf : ∀ t : ℝ≥0, cgf X μ (-(t : ℝ)) ≤ ψ t) :
    μ.real {ω | X ω ≤ ε} ≤
      ⨅ t : ℝ≥0, exp ((t : ℝ) * ε + ψ t) := by
  refine le_ciInf fun t ↦ ?_
  calc
    μ.real {ω | X ω ≤ ε} ≤
        exp (-(-(t : ℝ)) * ε + cgf X μ (-(t : ℝ))) :=
      measure_le_le_exp_cgf ε (neg_nonpos.mpr t.2) (h_int t)
    _ ≤ exp (-(-(t : ℝ)) * ε + ψ t) :=
      Real.exp_le_exp.mpr (add_le_add_right (h_cgf t) _)
    _ = exp ((t : ℝ) * ε + ψ t) := by rw [neg_neg]

end ProbabilityTheory
