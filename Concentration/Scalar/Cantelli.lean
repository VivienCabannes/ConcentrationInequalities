import Mathlib.Probability.Moments.Variance

open MeasureTheory Real

namespace ProbabilityTheory

variable {Ω : Type*} {mΩ : MeasurableSpace Ω} {μ : Measure Ω}

/-- Cantelli's one-sided variance inequality for a square-integrable real random variable. -/
lemma measure_sub_integral_ge_le_variance_div_add_sq
    [IsProbabilityMeasure μ] {X : Ω → ℝ} (hX : MemLp X 2 μ)
    {ε : ℝ} (hε : 0 < ε) :
    μ.real {ω | ε ≤ X ω - μ[X]} ≤
      Var[X; μ] / (Var[X; μ] + ε ^ 2) := by
  let v := Var[X; μ]
  let a := v / ε
  let Y := fun ω => X ω - μ[X]
  have hv : 0 ≤ v := by
    dsimp [v]
    exact variance_nonneg _ _
  have ha : 0 ≤ a := div_nonneg hv hε.le
  have hY : MemLp Y 2 μ := by
    dsimp [Y]
    exact hX.sub (memLp_const _)
  have hY_int : Integrable Y μ := hY.integrable (by norm_num)
  have hY_mean : ∫ ω, Y ω ∂μ = 0 := by
    dsimp [Y]
    rw [integral_sub (hX.integrable (by norm_num)) (integrable_const _)]
    simp
  have hY_sq : Integrable (fun ω => Y ω ^ 2) μ := hY.integrable_sq
  have hcross : Integrable (fun ω => 2 * a * Y ω) μ := hY_int.const_mul _
  have hshift : MemLp (fun ω => Y ω + a) 2 μ := hY.add (memLp_const _)
  have hshift_sq : Integrable (fun ω => (Y ω + a) ^ 2) μ := hshift.integrable_sq
  have hY_variance : (∫ ω, Y ω ^ 2 ∂μ) = v := by
    dsimp [Y, v]
    exact (variance_eq_integral hX.aemeasurable).symm
  have hshift_integral : (∫ ω, (Y ω + a) ^ 2 ∂μ) = v + a ^ 2 := by
    calc
      (∫ ω, (Y ω + a) ^ 2 ∂μ) =
          ∫ ω, (Y ω ^ 2 + 2 * a * Y ω) + a ^ 2 ∂μ := by
            apply integral_congr_ae
            filter_upwards [] with ω
            ring
      _ = (∫ ω, Y ω ^ 2 + 2 * a * Y ω ∂μ) + ∫ _ : Ω, a ^ 2 ∂μ :=
        integral_add (hY_sq.add hcross) (integrable_const _)
      _ = v + a ^ 2 := by
        rw [integral_add hY_sq hcross, integral_const_mul, hY_mean, hY_variance]
        simp
  have hmarkov := mul_meas_ge_le_integral_of_nonneg
    (μ := μ) (f := fun ω => (Y ω + a) ^ 2)
    (ae_of_all μ fun ω => sq_nonneg (Y ω + a)) hshift_sq ((ε + a) ^ 2)
  rw [hshift_integral] at hmarkov
  have hsubset :
      {ω | ε ≤ X ω - μ[X]} ⊆ {ω | (ε + a) ^ 2 ≤ (Y ω + a) ^ 2} := by
    intro ω hω
    change ε ≤ Y ω at hω
    change (ε + a) ^ 2 ≤ (Y ω + a) ^ 2
    apply (sq_le_sq₀ (add_nonneg hε.le ha) (add_nonneg (hε.le.trans hω) ha)).2
    simpa [add_comm] using add_le_add_right hω a
  have hscaled :
      (ε + a) ^ 2 * μ.real {ω | ε ≤ X ω - μ[X]} ≤ v + a ^ 2 := by
    calc
      _ ≤ (ε + a) ^ 2 * μ.real {ω | (ε + a) ^ 2 ≤ (Y ω + a) ^ 2} :=
        mul_le_mul_of_nonneg_left (measureReal_mono hsubset) (sq_nonneg _)
      _ ≤ v + a ^ 2 := hmarkov
  have hden : 0 < (ε + a) ^ 2 := sq_pos_of_pos (add_pos_of_pos_of_nonneg hε ha)
  have hratio :
      μ.real {ω | ε ≤ X ω - μ[X]} ≤ (v + a ^ 2) / (ε + a) ^ 2 := by
    apply (le_div_iff₀ hden).2
    simpa [mul_comm] using hscaled
  calc
    μ.real {ω | ε ≤ X ω - μ[X]} ≤ (v + a ^ 2) / (ε + a) ^ 2 := hratio
    _ = v / (v + ε ^ 2) := by
      dsimp [a]
      field_simp [hε.ne']
      ring
    _ = Var[X; μ] / (Var[X; μ] + ε ^ 2) := rfl

end ProbabilityTheory
