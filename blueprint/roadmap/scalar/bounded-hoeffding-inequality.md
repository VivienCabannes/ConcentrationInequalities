---
kind: node
declaration: theorem
statement: formalized
proof: formalized
lean: ProbabilityTheory.measure_sum_sub_integral_ge_le_of_iIndepFun_of_mem_Icc
---

# Bounded Hoeffding inequality

Let `mu` be a measure on a measurable space `Omega`, let `s` be a finite set
of indices, and let `X_i : Omega -> R` be an independent family relative to
`mu`. Suppose that, for every `i in s`, the function `X_i` is almost everywhere
measurable and

\[
  X_i(\omega) \in [a_i,b_i]
\]

for `mu`-almost every `omega`. Then, for every `epsilon >= 0`,

\[
  \mu_{\mathbb R}
    \left\{\omega : \epsilon \le
      \sum_{i\in s}\bigl(X_i(\omega)-\mu[X_i]\bigr)\right\}
  \le
  \exp\!\left(
    -\frac{2\epsilon^2}{\sum_{i\in s}(b_i-a_i)^2}
  \right).
\]

The quotient uses Lean's totalized real division. If the sum of squared ranges
is zero, the right-hand side is therefore `1`.

## Proof

Independence supplies a probability-measure instance for `mu`. Restrict the
family to the indices in `s` and set

\[
  Y_i = X_i-\mu[X_i]
\]

for each such index.

The bounded-variable form of Hoeffding's MGF lemma, applied to `X_i`, gives
`Y_i` the sub-Gaussian MGF parameter
`(||b_i-a_i||_+/2)^2`, whose real value is `(b_i-a_i)^2/4`. Measurable
translation preserves independence, and the individual sub-Gaussian
hypotheses supply the required exponential integrability. The independent
finite-sum MGF factorization therefore gives the sum the total parameter

\[
  C=\frac14\sum_{i\in s}(b_i-a_i)^2.
\]

If `C>0`, apply the upper-tail MGF Chernoff bound and choose the minimizing tilt
`t=epsilon/C`. This gives `exp(-epsilon^2/(2C))`, which becomes the displayed
bound after substituting the value of `C`. If `C=0`, the choice `t=0` gives the
bound `1`, exactly the value of the displayed expression under totalized
division.

The exact declaration is
`ProbabilityTheory.measure_sum_sub_integral_ge_le_of_iIndepFun_of_mem_Icc` in
this project's `Concentration/Scalar/BoundedHoeffding.lean`. Its
bounded-MGF and independent-sum ingredients are
`ProbabilityTheory.hasSubgaussianMGF_of_mem_Icc` and
`ProbabilityTheory.HasSubgaussianMGF.measure_sum_ge_le_of_iIndepFun` in
`Mathlib/Probability/Moments/SubGaussian.lean`.

## Depends on

None represented in this blueprint slice.

## Proof depends on

- [Independent finite-sum MGF factorization](../foundations/independent-finite-sum-mgf-factorization.md)
- [Upper-tail MGF Chernoff bound](../foundations/upper-tail-mgf-chernoff-bound.md)

## Sources and planning

- [Repository source map](../../sources/repository.md)
- [Roadmap](../README.md)
- [Coverage contract](../../coverage/README.md)
