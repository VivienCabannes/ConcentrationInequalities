# Bernoulli and Binomial Moment-Generating Functions

- IDs: `scalar.bernoulli_mgf`, `scalar.binomial_mgf`
- Status: complete
- Dependencies: Mathlib's finite-support Bernoulli and binomial integral formulas
- Module: `Concentration/Scalar/BernoulliBinomialMGF.lean`
- Intended upstream files: `Mathlib/Probability/Distributions/Bernoulli.lean`
  and `Mathlib/Probability/Distributions/Binomial.lean`

## Theorems

For `p : I` and `t : ℝ`, the MGF of the Bernoulli law supported on `0` and
`1` is

```lean
lemma mgf_id_bernoulliMeasure_one_zero (p : I) (t : ℝ) :
    mgf id Ber((1 : ℝ), 0, p) t =
      1 + (p : ℝ) * (exp t - 1)
```

The more general `mgf_id_bernoulliMeasure` evaluates the MGF of `Ber(x,y,p)`.
For `n : ℕ`, the real-valued binomial law satisfies

```lean
lemma mgf_id_map_cast_binomial (n : ℕ) (p : I) (t : ℝ) :
    mgf id Bin(ℝ, n, p) t =
      (1 + (p : ℝ) * (exp t - 1)) ^ n

lemma mgf_id_map_cast_binomial_le_exp (n : ℕ) (p : I) (t : ℝ) :
    mgf id Bin(ℝ, n, p) t ≤
      exp ((n : ℝ) * (p : ℝ) * (exp t - 1))
```

These results hold for every real tilt and include `n = 0` and `p = 0,1`.
They supply MGF infrastructure and do not by themselves complete the
Bernoulli Chernoff family.

## Existing API

Verified at Mathlib `v4.32.2` (`905b95818eb32af7874a58b427f50c1711a5e96c`):

- `integral_bernoulliMeasure` evaluates an integral over a two-point measure.
- `integral_map_cast_binomial` evaluates an integral over a real-valued
  binomial measure as a finite sum.
- Mathlib defines the generic `mgf`, but has no Bernoulli or binomial MGF
  identity or exponential envelope.

## Proof

Evaluate the Bernoulli integral directly. For the binomial law, evaluate the
finite-support integral and apply the binomial theorem. The envelope follows
from `1 + x ≤ exp x` with `x = p * (exp t - 1)` and monotonicity of natural
powers on nonnegative bases.

## References

- Boucheron, Lugosi, and Massart, *Concentration Inequalities*, Chapter 2.
- Wainwright, *High-Dimensional Statistics*, Chapter 2.

## Acceptance

- Both exact MGF identities and the binomial exponential envelope compile.
- All real tilts and degenerate parameter cases are covered.
- Narrow owning imports; no proof placeholders or new axioms.
- `lake build`, Mathlib `#lint`, and the standard-axiom check pass.
