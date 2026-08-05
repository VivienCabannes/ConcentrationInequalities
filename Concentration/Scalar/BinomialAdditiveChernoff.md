# Additive Binomial Chernoff Bounds

- IDs: `scalar.binomial_chernoff_additive_upper`,
  `scalar.binomial_chernoff_additive_lower`,
  `scalar.binomial_chernoff_additive_two_sided`
- Status: complete
- Dependencies: `scalar.binomial_chernoff_multiplicative_upper`,
  `scalar.binomial_chernoff_multiplicative_lower`, and the real-measure union bound
- Module: `Concentration/Scalar/BinomialAdditiveChernoff.lean`
- Intended upstream file: `Mathlib/Probability/Distributions/Binomial.lean`

## Theorems

Let `S` have real-valued binomial law `Bin(ℝ,n,p)`, set `μ = n * p`, and let
`a ≥ 0`. The upper and lower centered tails satisfy

```text
P{a ≤ S - μ}  ≤ exp (-a^2 / (2 * μ + a)),
P{S - μ ≤ -a} ≤ exp (-a^2 / (2 * μ)).
```

The absolute-deviation declarations give both the asymmetric union bound

```text
P{a ≤ |S - μ|} ≤ exp (-a^2 / (2 * μ + a))
                    + exp (-a^2 / (2 * μ))
```

and the standard common-rate form

```text
P{a ≤ |S - μ|} ≤ 2 * exp (-a^2 / (2 * μ + a)).
```

Every result is available for the canonical binomial measure and through a
`HasLaw` adapter for an arbitrary binomial random variable. The declarations
hold for every nonnegative `a`, including deviations larger than the mean and
the degenerate cases `n = 0` or `p = 0`.

## Existing API

Verified at Mathlib `v4.32.2` (`905b95818eb32af7874a58b427f50c1711a5e96c`):

The multiplicative module supplies the upper quadratic rate
`δ^2 / (2 + δ)` and the lower quadratic rate `δ^2 / 2`.
`MeasureTheory.measureReal_union_le` bounds the absolute-deviation event after
it is split into its upper and lower components, while `HasLaw.measureReal_eq`
transfers the canonical conclusions to an arbitrary sample space.

No additive or absolute-deviation binomial Chernoff declarations are present
in the pinned Mathlib source.

## Proof

For positive `μ`, substitute `δ = a / μ` in the corresponding multiplicative
bound. The lower-tail substitution applies when `a ≤ μ`; when `a > μ`, the
event lies below the nonnegative support of the binomial law. The zero-mean
cases are handled separately. In the displayed lower and asymmetric formulas,
Lean's totalized real division makes the corresponding lower-tail exponential
equal to one when `μ = 0`; the factor-two form uses support directly and retains
its sharper upper-tail rate.

Rewrite `{a ≤ |S - μ|}` as the union of `{a ≤ S - μ}` and
`{S - μ ≤ -a}`, then apply the real-measure union bound. Comparing the two
rates yields the factor-two form when `μ > 0`; the degenerate zero-mean case is
handled directly.

## References

- Boucheron, Lugosi, and Massart, *Concentration Inequalities*, Chapter 2.
- Wainwright, *High-Dimensional Statistics*, Chapter 2.

## Acceptance

- Upper, lower, asymmetric two-sided, and factor-two conclusions hold for
  every `a ≥ 0`.
- Zero mean, deviations above the mean, and `a = 0` are covered.
- Canonical-measure and `HasLaw` forms compile.
- No binary-KL completion claim is made.
- `lake build`, Mathlib `#lint`, and the standard-axiom check pass.
