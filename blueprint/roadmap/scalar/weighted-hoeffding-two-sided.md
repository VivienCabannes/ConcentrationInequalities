---
kind: node
declaration: theorem
statement: formalized
proof: formalized
lean: ProbabilityTheory.measure_abs_weighted_sum_sub_integral_ge_le_of_iIndepFun_of_mem_Icc
---

# Weighted Hoeffding two-sided inequality

Under the hypotheses of weighted Hoeffding, for every `epsilon >= 0`,

\[
  \mu_{\mathbb R}\left\{\omega:\epsilon\le
    \left|\sum_{i\in s}w_i(X_i(\omega)-\mu[X_i])\right|\right\}
  \le 2\exp\!\left(
    -\frac{2\epsilon^2}
      {\sum_{i\in s}w_i^2(b_i-a_i)^2}\right).
\]

## Proof

The absolute-deviation event is the union of the upper-tail events for the
weights `w_i` and `-w_i`. Both have the same squared-range denominator, so the
finite union bound gives twice the common upper bound.

The declaration is
`ProbabilityTheory.measure_abs_weighted_sum_sub_integral_ge_le_of_iIndepFun_of_mem_Icc`.

## Depends on

None represented in this blueprint slice.

## Proof depends on

- [Weighted Hoeffding inequality](weighted-hoeffding-inequality.md)

## Sources and planning

- [Repository source map](../../sources/repository.md)
- [Roadmap](../README.md)
- [Coverage contract](../../coverage/README.md)
