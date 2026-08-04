# Cantelli's One-Sided Variance Inequality

- ID: `scalar.cantelli`
- Status: complete
- Dependencies: Mathlib's variance identities, real Markov inequality, and `MemLp` API
- Module: `Concentration/Scalar/Cantelli.lean`
- Intended upstream file: `Mathlib/Probability/Moments/Variance.lean`

## Theorem

For a square-integrable real random variable on a probability space and every
strictly positive threshold `epsilon`,

```lean
lemma measure_sub_integral_ge_le_variance_div_add_sq
    [IsProbabilityMeasure μ] {X : Ω → ℝ} (hX : MemLp X 2 μ)
    {ε : ℝ} (hε : 0 < ε) :
    μ.real {ω | ε ≤ X ω - μ[X]} ≤
      Var[X; μ] / (Var[X; μ] + ε ^ 2)
```

The strict inequality `0 < epsilon` is mathematically necessary for this
formulation. At `epsilon = 0`, a constant random variable has variance zero,
so Lean evaluates the displayed right-hand side as `0 / 0 = 0`, while the
event `0 <= X - E[X]` can have probability one.

## Existing API

Verified at Mathlib `v4.32.2` (`905b95818eb32af7874a58b427f50c1711a5e96c`):

- `ProbabilityTheory.variance_eq_integral` and
  `ProbabilityTheory.variance_eq_sub` in
  `Mathlib/Probability/Moments/Variance.lean` identify the centered second
  moment and variance.
- `ProbabilityTheory.variance_nonneg`, `variance_add_const`, and
  `variance_sub_const` provide nonnegativity and shift invariance.
- `ProbabilityTheory.meas_ge_le_evariance_div_sq` and
  `ProbabilityTheory.meas_ge_le_variance_div_sq` are the existing symmetric
  Chebyshev inequalities.
- `MeasureTheory.mul_meas_ge_le_integral_of_nonneg` in
  `Mathlib/MeasureTheory/Integral/Bochner/Basic.lean` is real-valued Markov.
- `MeasureTheory.MemLp.integrable_sq` and `measureReal_mono` provide the
  integrability and event-monotonicity steps.

No Cantelli theorem, one-sided variance-ratio theorem, or equivalent
`variance / (variance + epsilon ^ 2)` result is present in the pinned source.

## Proof

Write `v = Var[X; μ]`, `Y = X - μ[X]`, and choose the optimizing shift
`a = v / epsilon`. Variance nonnegativity and `epsilon > 0` imply `a >= 0`.
Square integrability gives integrability of `(Y + a)^2`, while centering and
`variance_eq_integral` give

```text
integral (Y + a)^2 = v + a^2.
```

On the event `epsilon <= Y`, nonnegativity of both shifted sides gives
`(epsilon + a)^2 <= (Y + a)^2`. Apply real Markov to the latter square, use
`measureReal_mono` for the event inclusion, divide by the positive threshold,
and substitute `a = v / epsilon`. Field normalization yields exactly
`v / (v + epsilon^2)`.

## References

- Francesco Paolo Cantelli, *Sui confini della probabilita* (1928).
- Stephane Boucheron, Gabor Lugosi, and Pascal Massart,
  *Concentration Inequalities* (2013).
- Mathlib's `Probability.Moments.Variance` and real Markov implementations.

## Acceptance

- Narrow owning import; no proof placeholders or new axioms.
- `lake build` and Mathlib `#lint` pass.
- Axiom set is limited to `[propext, Classical.choice, Quot.sound]`.
- Mathematical review confirms the optimizing shift, event inclusion,
  constant, and zero-variance behavior for every strictly positive threshold.
