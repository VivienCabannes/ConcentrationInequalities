# Multiplicative Binomial Chernoff Bounds

- IDs: `scalar.binomial_chernoff_multiplicative_upper`,
  `scalar.binomial_chernoff_multiplicative_lower`
- Status: complete
- Dependencies: `scalar.binomial_mgf`, Mathlib's fixed-tilt Chernoff bounds,
  and the binomial zero-mass formula
- Module: `Concentration/Scalar/BinomialMultiplicativeChernoff.lean`
- Intended upstream file: `Mathlib/Probability/Distributions/Binomial.lean`

## Theorems

Let `S` have real-valued binomial law `Bin(ℝ,n,p)` and set `μ = n * p`. For
every `δ ≥ 0`,

```text
P{S ≥ (1 + δ) μ} ≤ exp (-μ * klFun (1 + δ))
                   ≤ exp (-μ * δ^2 / (2 + δ)).
```

For `0 ≤ δ ≤ 1`, the matching lower-tail declarations give

```text
P{S ≤ (1 - δ) μ} ≤ exp (-μ * klFun (1 - δ))
                   ≤ exp (-μ * δ^2 / 2).
```

Here Mathlib's `klFun x = x * log x + 1 - x`, so
`klFun (1 + δ) = (1 + δ) * log (1 + δ) - δ`. The module provides both
canonical-measure declarations and `HasLaw` adapters for arbitrary binomial
random variables. Both multiplicative directions are covered; additive,
two-sided, and binary-KL forms remain separate targets.

## Existing API

Verified at Mathlib `v4.32.2` (`905b95818eb32af7874a58b427f50c1711a5e96c`):

- `measure_ge_le_exp_mul_mgf` gives a fixed-tilt upper Chernoff bound.
- `measure_le_le_exp_mul_mgf` gives the corresponding negative-tilt lower
  Chernoff bound.
- `binomial_real_zero` identifies the zero-count atom needed at `δ = 1`.
- `Real.le_log_one_add_of_nonneg` supplies the logarithmic estimate used for
  the upper quadratic rate simplification; `Real.log_le_sub_one_of_pos`
  supplies the lower quadratic rate estimate.
- `HasLaw.measureReal_eq` transfers a measurable event from a random variable
  to its law.

Mathlib's one-variable `klFun` is the Bennett/Poisson rate used here. It is not
the binary Bernoulli divergence; exact binary-KL tails require a separate
two-term rate interface.

## Proof

Apply the fixed-tilt Chernoff bound at `t = log (1 + δ)` and use the binomial
MGF envelope. Algebra identifies the exponent with `-μ * klFun (1 + δ)`.
The inequality `δ^2 / (2 + δ) ≤ klFun (1 + δ)` gives the standard quadratic
corollary. The lower proof uses `t = log (1 - δ)` when `δ < 1`; at `δ = 1`,
the zero-count probability `(1 - p)^n` is bounded directly by `exp (-n p)`.
Monotonicity of `klFun x - (1 - x)^2 / 2` on `[0,1]` gives the lower quadratic
rate. `HasLaw.measureReal_eq` supplies the arbitrary-sample-space adapters.

## References

- Boucheron, Lugosi, and Massart, *Concentration Inequalities*, Theorem 2.3.
- Wainwright, *High-Dimensional Statistics*, Chapter 2.

## Acceptance

- Upper `klFun`-rate and quadratic bounds hold for every `δ ≥ 0`.
- Lower `klFun`-rate and quadratic bounds hold on the closed interval
  `0 ≤ δ ≤ 1`, including `δ = 1`.
- Zero mean and degenerate binomial laws are covered without case splits on
  `n` or `p`.
- Canonical-measure and `HasLaw` forms compile.
- No additive, two-sided, or binary-KL completion claim is made.
- `lake build`, Mathlib `#lint`, and the standard-axiom check pass.
