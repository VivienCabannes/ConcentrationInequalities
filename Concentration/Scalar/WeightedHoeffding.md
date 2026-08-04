# Weighted Hoeffding Inequality

- ID: `scalar.weighted_hoeffding`
- Status: complete
- Dependency: `scalar.bounded_hoeffding`
- Module: `Concentration/Scalar/WeightedHoeffding.lean`
- Intended upstream file: `Mathlib/Probability/Moments/SubGaussian.lean`

## Theorems

For a finite independent family with `X i` almost surely in `[a i, b i]`,
arbitrary real weights `w i`, and `epsilon >= 0`, the module bounds the upper
tail of

```text
sum i in s, w i * (X i - integral (X i) mu)
```

by

```text
exp (-2 * epsilon^2 / sum i in s, w i^2 * (b i - a i)^2).
```

It provides the matching lower-tail bound with the same right-hand side and
the absolute-deviation bound with a factor `2`. The declarations are:

- `measure_weighted_sum_sub_integral_ge_le_of_iIndepFun_of_mem_Icc`
- `measure_weighted_sum_sub_integral_le_neg_le_of_iIndepFun_of_mem_Icc`
- `measure_abs_weighted_sum_sub_integral_ge_le_of_iIndepFun_of_mem_Icc`

## Existing API and Proof

Apply bounded Hoeffding to `Y i = w i * X i`. Its almost-sure interval has
endpoints `min (w i * a i) (w i * b i)` and
`max (w i * a i) (w i * b i)`, whose squared width is
`w i ^ 2 * (b i - a i) ^ 2`. Integral linearity identifies the centered sum.
The lower tail uses weights `-w`; the two-sided result is the union of the
upper bounds for `w` and `-w`.

## Acceptance

- Signed weights require no sign hypothesis.
- The constants agree in zero-width and zero-weight edge cases.
- `lake build`, Mathlib `#lint`, and the standard-axiom check pass.

