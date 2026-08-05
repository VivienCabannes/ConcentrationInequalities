import Concentration.Scalar.BinomialMultiplicativeChernoff

open MeasureTheory Real
open scoped ProbabilityTheory unitInterval

namespace ProbabilityTheory

private lemma measure_map_cast_binomial_real_Iio_zero_eq_zero (n : ℕ) (p : I) :
    Bin(ℝ, n, p).real (Set.Iio 0) = 0 := by
  rw [map_measureReal_apply (by fun_prop) measurableSet_Iio]
  have hpre : (Nat.cast : ℕ → ℝ) ⁻¹' Set.Iio 0 = ∅ := by
    ext k
    simp
  rw [hpre, measureReal_empty]

private lemma setOf_le_abs_sub_eq_union (m a : ℝ) :
    {x : ℝ | a ≤ |x - m|} = {x | a ≤ x - m} ∪ {x | x - m ≤ -a} := by
  ext x
  simp only [Set.mem_setOf_eq, Set.mem_union]
  rw [le_abs]
  constructor
  · rintro (h | h)
    · exact Or.inl h
    · exact Or.inr (by linarith)
  · rintro (h | h)
    · exact Or.inl h
    · exact Or.inr (by linarith)

private lemma setOf_sub_le_neg_subset_Iio {m a : ℝ} (h : m < a) :
    {x : ℝ | x - m ≤ -a} ⊆ Set.Iio 0 := by
  intro x hx
  change x - m ≤ -a at hx
  change x < 0
  linarith

/-- The upper additive binomial Chernoff bound for every nonnegative deviation. -/
lemma measure_map_cast_binomial_sub_mean_ge_le_exp_neg_sq_div_two_mul_add
    (n : ℕ) (p : I) {a : ℝ} (ha : 0 ≤ a) :
    Bin(ℝ, n, p).real
        {x | a ≤ x - (n : ℝ) * (p : ℝ)} ≤
      exp (-a ^ 2 / (2 * ((n : ℝ) * (p : ℝ)) + a)) := by
  let m := (n : ℝ) * (p : ℝ)
  change Bin(ℝ, n, p).real {x | a ≤ x - m} ≤
    exp (-a ^ 2 / (2 * m + a))
  have hm_nonneg : 0 ≤ m := mul_nonneg (Nat.cast_nonneg n) (unitInterval.nonneg p)
  by_cases hm_zero : m = 0
  · rcases ha.eq_or_lt with rfl | ha_pos
    · calc
        Bin(ℝ, n, p).real {x | 0 ≤ x - m} ≤ 1 := measureReal_le_one
        _ = exp (-(0 : ℝ) ^ 2 / (2 * m + 0)) := by simp [hm_zero]
    · have h_int : Integrable (fun x : ℝ ↦ exp ((1 : ℝ) * id x)) Bin(ℝ, n, p) :=
        integrable_map_cast_binomial (R := ℝ) (n := n) (p := p) _
      have hmgf : mgf id Bin(ℝ, n, p) 1 ≤ exp (m * (exp 1 - 1)) := by
        simpa [m] using mgf_id_map_cast_binomial_le_exp n p 1
      have hevent : {x : ℝ | a ≤ x - m} = {x | m + a ≤ x} := by
        ext x
        simp only [Set.mem_setOf_eq]
        constructor <;> intro h <;> linarith
      rw [hevent]
      calc
        Bin(ℝ, n, p).real {x | m + a ≤ x} ≤
            exp (-(1 : ℝ) * (m + a)) * mgf id Bin(ℝ, n, p) 1 :=
          measure_ge_le_exp_mul_mgf
            (X := (id : ℝ → ℝ)) (μ := Bin(ℝ, n, p)) (t := (1 : ℝ))
            (m + a) zero_le_one h_int
        _ ≤ exp (-(1 : ℝ) * (m + a)) * exp (m * (exp 1 - 1)) :=
          mul_le_mul_of_nonneg_left hmgf (Real.exp_nonneg _)
        _ = exp (-a) := by
          rw [← Real.exp_add]
          congr 1
          rw [hm_zero]
          ring
        _ = exp (-a ^ 2 / (2 * m + a)) := by
          congr 1
          rw [hm_zero]
          field_simp [ha_pos.ne']; ring
  · have hm_pos : 0 < m := lt_of_le_of_ne hm_nonneg (Ne.symm hm_zero)
    let δ := a / m
    have hδ : 0 ≤ δ := div_nonneg ha hm_pos.le
    have hthreshold : (1 + δ) * (n : ℝ) * (p : ℝ) = m + a := by
      rw [mul_assoc]
      change (1 + δ) * m = m + a
      dsimp [δ]
      field_simp [hm_pos.ne']
    have hden : 0 < 2 * m + a := by linarith
    have hrate : m * δ ^ 2 / (2 + δ) = a ^ 2 / (2 * m + a) := by
      dsimp [δ]
      field_simp [hm_pos.ne', hden.ne']
    have hevent : {x : ℝ | a ≤ x - m} =
        {x | (1 + δ) * (n : ℝ) * (p : ℝ) ≤ x} := by
      ext x
      simp only [Set.mem_setOf_eq]
      rw [hthreshold]
      constructor <;> intro h <;> linarith
    rw [hevent]
    calc
      Bin(ℝ, n, p).real
          {x | (1 + δ) * (n : ℝ) * (p : ℝ) ≤ x} ≤
          exp (-(n : ℝ) * (p : ℝ) * δ ^ 2 / (2 + δ)) :=
        measure_map_cast_binomial_ge_le_exp_neg_mul_sq_div_two_add n p hδ
      _ = exp (-(m * δ ^ 2 / (2 + δ))) := by
        congr 1
        dsimp [m]
        ring
      _ = exp (-a ^ 2 / (2 * m + a)) := by rw [hrate, neg_div]

/-- The lower additive binomial Chernoff bound for every nonnegative deviation.
When the binomial mean is zero, totalized real division makes the right-hand
side equal to one. -/
lemma measure_map_cast_binomial_sub_mean_le_neg_le_exp_neg_sq_div_two_mul
    (n : ℕ) (p : I) {a : ℝ} (ha : 0 ≤ a) :
    Bin(ℝ, n, p).real
        {x | x - (n : ℝ) * (p : ℝ) ≤ -a} ≤
      exp (-a ^ 2 / (2 * ((n : ℝ) * (p : ℝ)))) := by
  let m := (n : ℝ) * (p : ℝ)
  change Bin(ℝ, n, p).real {x | x - m ≤ -a} ≤ exp (-a ^ 2 / (2 * m))
  have hm_nonneg : 0 ≤ m := mul_nonneg (Nat.cast_nonneg n) (unitInterval.nonneg p)
  by_cases hm_zero : m = 0
  · calc
      Bin(ℝ, n, p).real {x | x - m ≤ -a} ≤ 1 := measureReal_le_one
      _ = exp (-a ^ 2 / (2 * m)) := by simp [hm_zero]
  · have hm_pos : 0 < m := lt_of_le_of_ne hm_nonneg (Ne.symm hm_zero)
    by_cases ha_le : a ≤ m
    · let δ := a / m
      have hδ : 0 ≤ δ := div_nonneg ha hm_pos.le
      have hδ_le_one : δ ≤ 1 := (div_le_one hm_pos).2 ha_le
      have hthreshold : (1 - δ) * (n : ℝ) * (p : ℝ) = m - a := by
        rw [mul_assoc]
        change (1 - δ) * m = m - a
        dsimp [δ]
        field_simp [hm_pos.ne']
      have hrate : m * δ ^ 2 / 2 = a ^ 2 / (2 * m) := by
        dsimp [δ]
        field_simp [hm_pos.ne']
      have hevent : {x : ℝ | x - m ≤ -a} =
          {x | x ≤ (1 - δ) * (n : ℝ) * (p : ℝ)} := by
        ext x
        simp only [Set.mem_setOf_eq]
        rw [hthreshold]
        constructor <;> intro h <;> linarith
      rw [hevent]
      calc
        Bin(ℝ, n, p).real
            {x | x ≤ (1 - δ) * (n : ℝ) * (p : ℝ)} ≤
            exp (-(n : ℝ) * (p : ℝ) * δ ^ 2 / 2) :=
          measure_map_cast_binomial_le_le_exp_neg_mul_sq_div_two
            n p hδ hδ_le_one
        _ = exp (-(m * δ ^ 2 / 2)) := by
          congr 1
          dsimp [m]
          ring
        _ = exp (-a ^ 2 / (2 * m)) := by rw [hrate, neg_div]
    · have hm_lt_a : m < a := lt_of_not_ge ha_le
      have hsubset := setOf_sub_le_neg_subset_Iio hm_lt_a
      calc
        Bin(ℝ, n, p).real {x | x - m ≤ -a} ≤
            Bin(ℝ, n, p).real (Set.Iio 0) := measureReal_mono hsubset
        _ = 0 := measure_map_cast_binomial_real_Iio_zero_eq_zero n p
        _ ≤ exp (-a ^ 2 / (2 * m)) := Real.exp_nonneg _

/-- The asymmetric two-sided additive binomial Chernoff bound. -/
lemma measure_abs_map_cast_binomial_sub_mean_ge_le_exp_add_exp
    (n : ℕ) (p : I) {a : ℝ} (ha : 0 ≤ a) :
    Bin(ℝ, n, p).real
        {x | a ≤ |x - (n : ℝ) * (p : ℝ)|} ≤
      exp (-a ^ 2 / (2 * ((n : ℝ) * (p : ℝ)) + a)) +
        exp (-a ^ 2 / (2 * ((n : ℝ) * (p : ℝ)))) := by
  let m := (n : ℝ) * (p : ℝ)
  change Bin(ℝ, n, p).real {x | a ≤ |x - m|} ≤
    exp (-a ^ 2 / (2 * m + a)) + exp (-a ^ 2 / (2 * m))
  rw [setOf_le_abs_sub_eq_union]
  calc
    Bin(ℝ, n, p).real ({x | a ≤ x - m} ∪ {x | x - m ≤ -a}) ≤
        Bin(ℝ, n, p).real {x | a ≤ x - m} +
          Bin(ℝ, n, p).real {x | x - m ≤ -a} :=
      measureReal_union_le _ _
    _ ≤ exp (-a ^ 2 / (2 * m + a)) + exp (-a ^ 2 / (2 * m)) :=
      add_le_add
        (measure_map_cast_binomial_sub_mean_ge_le_exp_neg_sq_div_two_mul_add n p ha)
        (measure_map_cast_binomial_sub_mean_le_neg_le_exp_neg_sq_div_two_mul n p ha)

/-- The standard factor-two absolute-deviation binomial Chernoff bound. -/
lemma measure_abs_map_cast_binomial_sub_mean_ge_le_two_mul_exp_neg_sq_div_two_mul_add
    (n : ℕ) (p : I) {a : ℝ} (ha : 0 ≤ a) :
    Bin(ℝ, n, p).real
        {x | a ≤ |x - (n : ℝ) * (p : ℝ)|} ≤
      2 * exp (-a ^ 2 / (2 * ((n : ℝ) * (p : ℝ)) + a)) := by
  let m := (n : ℝ) * (p : ℝ)
  change Bin(ℝ, n, p).real {x | a ≤ |x - m|} ≤
    2 * exp (-a ^ 2 / (2 * m + a))
  have hm_nonneg : 0 ≤ m := mul_nonneg (Nat.cast_nonneg n) (unitInterval.nonneg p)
  by_cases hm_zero : m = 0
  · rcases ha.eq_or_lt with rfl | ha_pos
    · calc
        Bin(ℝ, n, p).real {x | 0 ≤ |x - m|} ≤ 1 := measureReal_le_one
        _ ≤ 2 * exp (-(0 : ℝ) ^ 2 / (2 * m + 0)) := by simp
    · have hevent : {x : ℝ | a ≤ |x - m|} =
          {x | a ≤ x - m} ∪ {x | x - m ≤ -a} := setOf_le_abs_sub_eq_union m a
      have hm_lt_a : m < a := by simpa [hm_zero] using ha_pos
      have hsubset := setOf_sub_le_neg_subset_Iio hm_lt_a
      rw [hevent]
      calc
        Bin(ℝ, n, p).real ({x | a ≤ x - m} ∪ {x | x - m ≤ -a}) ≤
            Bin(ℝ, n, p).real {x | a ≤ x - m} +
              Bin(ℝ, n, p).real {x | x - m ≤ -a} :=
          measureReal_union_le _ _
        _ ≤ exp (-a ^ 2 / (2 * m + a)) + 0 :=
          add_le_add
            (measure_map_cast_binomial_sub_mean_ge_le_exp_neg_sq_div_two_mul_add n p ha)
            ((measureReal_mono hsubset).trans_eq
              (measure_map_cast_binomial_real_Iio_zero_eq_zero n p))
        _ ≤ 2 * exp (-a ^ 2 / (2 * m + a)) := by
          nlinarith [Real.exp_nonneg (-a ^ 2 / (2 * m + a))]
  · have hm_pos : 0 < m := lt_of_le_of_ne hm_nonneg (Ne.symm hm_zero)
    have hfrac : a ^ 2 / (2 * m + a) ≤ a ^ 2 / (2 * m) :=
      div_le_div_of_nonneg_left (sq_nonneg a) (by positivity) (by linarith)
    have hexp : exp (-a ^ 2 / (2 * m)) ≤ exp (-a ^ 2 / (2 * m + a)) :=
      Real.exp_le_exp.mpr <| by
        simpa only [neg_div] using neg_le_neg hfrac
    calc
      Bin(ℝ, n, p).real {x | a ≤ |x - m|} ≤
          exp (-a ^ 2 / (2 * m + a)) + exp (-a ^ 2 / (2 * m)) :=
        measure_abs_map_cast_binomial_sub_mean_ge_le_exp_add_exp n p ha
      _ ≤ exp (-a ^ 2 / (2 * m + a)) + exp (-a ^ 2 / (2 * m + a)) :=
        add_le_add_right hexp _
      _ = 2 * exp (-a ^ 2 / (2 * m + a)) := by ring

/-- The upper additive Chernoff bound for any random variable with binomial law. -/
lemma HasLaw.measure_sub_mean_ge_le_exp_neg_sq_div_two_mul_add_map_cast_binomial
    {Ω : Type*} {mΩ : MeasurableSpace Ω} {P : Measure Ω} {X : Ω → ℝ}
    {n : ℕ} {p : I} (hX : HasLaw X Bin(ℝ, n, p) P)
    {a : ℝ} (ha : 0 ≤ a) :
    P.real {ω | a ≤ X ω - (n : ℝ) * (p : ℝ)} ≤
      exp (-a ^ 2 / (2 * ((n : ℝ) * (p : ℝ)) + a)) := by
  calc
    P.real {ω | a ≤ X ω - (n : ℝ) * (p : ℝ)} =
        Bin(ℝ, n, p).real {x | a ≤ x - (n : ℝ) * (p : ℝ)} :=
      hX.measureReal_eq
        (p := fun x : ℝ ↦ a ≤ x - (n : ℝ) * (p : ℝ)) (by measurability)
    _ ≤ exp (-a ^ 2 / (2 * ((n : ℝ) * (p : ℝ)) + a)) :=
      measure_map_cast_binomial_sub_mean_ge_le_exp_neg_sq_div_two_mul_add n p ha

/-- The lower additive Chernoff bound for any random variable with binomial law. -/
lemma HasLaw.measure_sub_mean_le_neg_le_exp_neg_sq_div_two_mul_map_cast_binomial
    {Ω : Type*} {mΩ : MeasurableSpace Ω} {P : Measure Ω} {X : Ω → ℝ}
    {n : ℕ} {p : I} (hX : HasLaw X Bin(ℝ, n, p) P)
    {a : ℝ} (ha : 0 ≤ a) :
    P.real {ω | X ω - (n : ℝ) * (p : ℝ) ≤ -a} ≤
      exp (-a ^ 2 / (2 * ((n : ℝ) * (p : ℝ)))) := by
  calc
    P.real {ω | X ω - (n : ℝ) * (p : ℝ) ≤ -a} =
        Bin(ℝ, n, p).real {x | x - (n : ℝ) * (p : ℝ) ≤ -a} :=
      hX.measureReal_eq
        (p := fun x : ℝ ↦ x - (n : ℝ) * (p : ℝ) ≤ -a) (by measurability)
    _ ≤ exp (-a ^ 2 / (2 * ((n : ℝ) * (p : ℝ)))) :=
      measure_map_cast_binomial_sub_mean_le_neg_le_exp_neg_sq_div_two_mul n p ha

/-- The asymmetric two-sided additive bound for any random variable with binomial law. -/
lemma HasLaw.measure_abs_sub_mean_ge_le_exp_add_exp_map_cast_binomial
    {Ω : Type*} {mΩ : MeasurableSpace Ω} {P : Measure Ω} {X : Ω → ℝ}
    {n : ℕ} {p : I} (hX : HasLaw X Bin(ℝ, n, p) P)
    {a : ℝ} (ha : 0 ≤ a) :
    P.real {ω | a ≤ |X ω - (n : ℝ) * (p : ℝ)|} ≤
      exp (-a ^ 2 / (2 * ((n : ℝ) * (p : ℝ)) + a)) +
        exp (-a ^ 2 / (2 * ((n : ℝ) * (p : ℝ)))) := by
  calc
    P.real {ω | a ≤ |X ω - (n : ℝ) * (p : ℝ)|} =
        Bin(ℝ, n, p).real {x | a ≤ |x - (n : ℝ) * (p : ℝ)|} :=
      hX.measureReal_eq
        (p := fun x : ℝ ↦ a ≤ |x - (n : ℝ) * (p : ℝ)|) (by measurability)
    _ ≤ exp (-a ^ 2 / (2 * ((n : ℝ) * (p : ℝ)) + a)) +
        exp (-a ^ 2 / (2 * ((n : ℝ) * (p : ℝ)))) :=
      measure_abs_map_cast_binomial_sub_mean_ge_le_exp_add_exp n p ha

/-- The factor-two absolute-deviation bound for any random variable with binomial law. -/
lemma HasLaw.measure_abs_sub_mean_ge_le_two_mul_exp_neg_sq_div_two_mul_add_map_cast_binomial
    {Ω : Type*} {mΩ : MeasurableSpace Ω} {P : Measure Ω} {X : Ω → ℝ}
    {n : ℕ} {p : I} (hX : HasLaw X Bin(ℝ, n, p) P)
    {a : ℝ} (ha : 0 ≤ a) :
    P.real {ω | a ≤ |X ω - (n : ℝ) * (p : ℝ)|} ≤
      2 * exp (-a ^ 2 / (2 * ((n : ℝ) * (p : ℝ)) + a)) := by
  calc
    P.real {ω | a ≤ |X ω - (n : ℝ) * (p : ℝ)|} =
        Bin(ℝ, n, p).real {x | a ≤ |x - (n : ℝ) * (p : ℝ)|} :=
      hX.measureReal_eq
        (p := fun x : ℝ ↦ a ≤ |x - (n : ℝ) * (p : ℝ)|) (by measurability)
    _ ≤ 2 * exp (-a ^ 2 / (2 * ((n : ℝ) * (p : ℝ)) + a)) :=
      measure_abs_map_cast_binomial_sub_mean_ge_le_two_mul_exp_neg_sq_div_two_mul_add n p ha

end ProbabilityTheory
