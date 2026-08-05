# Optimized CGF Chernoff Bounds

- IDs: `scalar.optimized_chernoff_upper`, `scalar.optimized_chernoff_lower`
- Status: complete
- Dependencies: Mathlib's fixed-tilt CGF Chernoff bounds
- Module: `Concentration/Scalar/OptimizedChernoff.lean`
- Intended upstream file: `Mathlib/Probability/Moments/Basic.lean`

## Theorems

For a real random variable on a finite measure space, optimize the existing
fixed-tilt Chernoff inequalities over any specified nonempty set of admissible
tilts. The general supplied-envelope upper-tail form is

```lean
lemma measure_ge_le_iInf_exp_of_cgf_le_on [IsFiniteMeasure μ] (ε : ℝ)
    (T : Set ℝ) (hT : T.Nonempty) (ψ : ℝ → ℝ)
    (hT_nonneg : ∀ t ∈ T, 0 ≤ t)
    (h_int : ∀ t ∈ T, Integrable (fun ω ↦ exp (t * X ω)) μ)
    (h_cgf : ∀ t ∈ T, cgf X μ t ≤ ψ t) :
    μ.real {ω | ε ≤ X ω} ≤
      ⨅ t : T, exp (-(t : ℝ) * ε + ψ t)
```

The lower-tail counterpart `measure_le_le_iInf_exp_of_cgf_le_on` instead
requires every member of `T` to be nonpositive. These set-indexed declarations
cover finite CGF domains such as the standard sub-gamma interval.

The convenient full-half-line upper-tail raw-CGF form is

```lean
lemma measure_ge_le_iInf_exp_cgf [IsFiniteMeasure μ] (ε : ℝ)
    (h_int : ∀ t : ℝ≥0, Integrable (fun ω ↦ exp ((t : ℝ) * X ω)) μ) :
    μ.real {ω | ε ≤ X ω} ≤
      ⨅ t : ℝ≥0, exp (-(t : ℝ) * ε + cgf X μ t)
```

and `measure_ge_le_iInf_exp_of_cgf_le` replaces the CGF by any supplied
majorant `ψ : ℝ≥0 → ℝ`. The full-half-line lower-tail declarations
`measure_le_le_iInf_exp_cgf` and
`measure_le_le_iInf_exp_of_cgf_neg_le` use the nonpositive tilt `-t`, indexed
by its nonnegative magnitude.

This multiplicative infimum is the optimized Chernoff interface. It deliberately
does not define a real-valued Legendre supremum:
when the rate is unbounded, the correct exponential bound is zero, whereas a
conditionally complete real `sSup` would require a boundedness hypothesis.

## Existing API

Verified at Mathlib `v4.32.2` (`905b95818eb32af7874a58b427f50c1711a5e96c`):

- `ProbabilityTheory.measure_ge_le_exp_cgf` gives the upper tail at one
  nonnegative tilt.
- `ProbabilityTheory.measure_le_le_exp_cgf` gives the lower tail at one
  nonpositive tilt.
- `le_ciInf` constructs an indexed-infimum bound from a common pointwise lower
  bound. The probability itself supplies that common lower bound, so callers
  need no separate boundedness obligation.

No optimized infimum or Legendre-transform wrapper is present in the pinned
source.

## Proof

For each tilt in the chosen set, apply the existing fixed-tilt theorem and then
use `le_ciInf`. For a supplied envelope, monotonicity of `Real.exp` replaces
the CGF by `ψ t`. The half-line lower-tail proof applies the fixed-tilt theorem
at `-t`; the identity `-(-t) = t` normalizes its exponent.

## References

- Boucheron, Lugosi, and Massart, *Concentration Inequalities*, Chapter 2.
- Wainwright, *High-Dimensional Statistics*, Chapter 2.
- Mathlib's `Probability.Moments.Basic` Chernoff implementation.

## Acceptance

- Both tail directions, restricted-domain envelopes, and full-half-line forms
  compile.
- Narrow owning import; no proof placeholders or new axioms.
- `lake build`, Mathlib `#lint`, and the standard-axiom check pass.
- Mathematical review confirms the tilt signs and the behavior when the
  optimized rate is unbounded.
