---
kind: node
declaration: theorem
statement: formalized
proof: formalized
lean: ProbabilityTheory.measure_abs_empirical_mean_sub_integral_ge_le_of_iIndepFun_of_mem_Icc
---

# Empirical-mean Hoeffding two-sided inequality

Let `s` be nonempty with `n = |s|`, and suppose the independent variables
`X_i` are almost everywhere measurable and almost surely in `[a_i,b_i]`.
Then, for every `epsilon >= 0`,

\[
  \mu_{\mathbb R}\left\{\omega:\epsilon\le
    \left|\frac1n\sum_{i\in s}(X_i(\omega)-\mu[X_i])\right|\right\}
  \le 2\exp\!\left(
    -\frac{2n^2\epsilon^2}{\sum_{i\in s}(b_i-a_i)^2}\right).
\]

## Proof

Apply the weighted two-sided Hoeffding inequality with constant weight `1/n`.
Nonemptiness supplies the nonzero denominator needed to simplify the weighted
squared ranges to the displayed exponent.

The declaration is
`ProbabilityTheory.measure_abs_empirical_mean_sub_integral_ge_le_of_iIndepFun_of_mem_Icc`.

## Depends on

None represented in this blueprint slice.

## Proof depends on

- [Weighted Hoeffding two-sided inequality](weighted-hoeffding-two-sided.md)

## Sources and planning

- [Repository source map](../../sources/repository.md)
- [Roadmap](../README.md)
- [Coverage contract](../../coverage/README.md)
