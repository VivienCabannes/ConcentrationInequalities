# Empirical-Mean Hoeffding Inequality

- ID: `scalar.empirical_mean_hoeffding`
- Status: complete
- Dependency: `scalar.weighted_hoeffding`
- Module: `Concentration/Scalar/EmpiricalMeanHoeffding.lean`
- Intended upstream file: `Mathlib/Probability/Moments/SubGaussian.lean`

## Theorems

For a nonempty finite independent family and `n = s.card`, the centered
empirical mean has upper and lower tails bounded by

```text
exp (-2 * n^2 * epsilon^2 / sum i in s, (b i - a i)^2).
```

The absolute-deviation form has a factor `2`. When every variable lies in the
same interval `[a, b]`, these bounds simplify to

```text
exp (-2 * n * epsilon^2 / (b - a)^2)
```

and twice that expression, respectively. The public API contains upper-tail,
lower-tail, and absolute-tail declarations, with `_const` declarations for the
common-interval forms.

## Existing API and Proof

Specialize weighted Hoeffding to the constant weight `1 / n`. Nonemptiness
supplies `n != 0`; finite-sum algebra turns the weighted range denominator into
`n^-2 * sum i in s, (b i - a i)^2`. In the common-interval case the remaining
sum is `n * (b - a)^2`.

## Acceptance

- Both varying and common ranges have upper, lower, and two-sided interfaces.
- Empty samples are excluded explicitly through `s.Nonempty`.
- `lake build`, Mathlib `#lint`, and the standard-axiom check pass.

