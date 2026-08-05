---
kind: node
declaration: theorem
statement: formalized
proof: formalized
lean: ProbabilityTheory.measure_abs_empirical_mean_sub_integral_ge_le_of_iIndepFun_of_mem_Icc_const
---

# Common-interval empirical-mean Hoeffding two-sided inequality

Under the two-sided empirical-mean Hoeffding hypotheses, suppose every
variable lies almost surely in the same interval `[a,b]`. Then, for every
`epsilon >= 0`,

\[
  \mu_{\mathbb R}\left\{\omega:\epsilon\le
    \left|\frac1n\sum_{i\in s}(X_i(\omega)-\mu[X_i])\right|\right\}
  \le 2\exp\!\left(-\frac{2n\epsilon^2}{(b-a)^2}\right).
\]

## Proof

Specialize the varying-range two-sided inequality to constant endpoints. The
sum of squared widths is `n (b-a)^2`, which yields the common-interval bound.

The declaration is
`ProbabilityTheory.measure_abs_empirical_mean_sub_integral_ge_le_of_iIndepFun_of_mem_Icc_const`.

## Depends on

None represented in this blueprint slice.

## Proof depends on

- [Empirical-mean Hoeffding two-sided inequality](empirical-mean-hoeffding-two-sided.md)

## Sources and planning

- [Repository source map](../../sources/repository.md)
- [Roadmap](../README.md)
- [Coverage contract](../../coverage/README.md)
