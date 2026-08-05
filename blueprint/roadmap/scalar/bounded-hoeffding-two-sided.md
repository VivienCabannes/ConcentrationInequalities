---
kind: node
declaration: theorem
statement: formalized
proof: formalized
lean: ProbabilityTheory.measure_abs_sum_sub_integral_ge_le_of_iIndepFun_of_mem_Icc
---

# Bounded Hoeffding two-sided inequality

Under the hypotheses of the bounded Hoeffding inequality, for every
`epsilon >= 0`,

\[
  \mu_{\mathbb R}\left\{\omega:\epsilon\le
    \left|\sum_{i\in s}(X_i(\omega)-\mu[X_i])\right|\right\}
  \le 2\exp\!\left(
    -\frac{2\epsilon^2}{\sum_{i\in s}(b_i-a_i)^2}\right).
\]

## Proof

The centered independent sum is sub-Gaussian with parameter one quarter of
the sum of squared ranges. Apply the scalar two-sided sub-Gaussian tail bound
and normalize this parameter. The factor `2` accounts for the upper and lower
deviation events.

The declaration is
`ProbabilityTheory.measure_abs_sum_sub_integral_ge_le_of_iIndepFun_of_mem_Icc`.

## Depends on

None represented in this blueprint slice.

## Proof depends on

- [Scalar two-sided sub-Gaussian tail bound](scalar-two-sided-sub-gaussian-tail-bound.md)
- [Independent finite-sum MGF factorization](../foundations/independent-finite-sum-mgf-factorization.md)

## Sources and planning

- [Repository source map](../../sources/repository.md)
- [Roadmap](../README.md)
- [Coverage contract](../../coverage/README.md)
