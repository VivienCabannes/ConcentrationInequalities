---
kind: node
declaration: theorem
statement: formalized
proof: formalized
lean: ProbabilityTheory.measure_empirical_mean_sub_integral_le_neg_le_of_iIndepFun_of_mem_Icc_const
---

# Common-interval empirical-mean Hoeffding lower-tail inequality

Under the empirical-mean Hoeffding hypotheses, suppose every variable lies
almost surely in the same interval `[a,b]`. Then, for every `epsilon >= 0`,

\[
  \mu_{\mathbb R}\left\{\omega:
    \frac1n\sum_{i\in s}(X_i(\omega)-\mu[X_i])\le-\epsilon\right\}
  \le \exp\!\left(-\frac{2n\epsilon^2}{(b-a)^2}\right).
\]

## Proof

Specialize the varying-range lower-tail inequality to constant endpoints.
The sum of squared widths is `n (b-a)^2`; canceling the nonzero sample size
gives the stated exponent.

The declaration is
`ProbabilityTheory.measure_empirical_mean_sub_integral_le_neg_le_of_iIndepFun_of_mem_Icc_const`.

## Depends on

None represented in this blueprint slice.

## Proof depends on

- [Empirical-mean Hoeffding lower-tail inequality](empirical-mean-hoeffding-lower-tail.md)

## Sources and planning

- [Repository source map](../../sources/repository.md)
- [Roadmap](../README.md)
- [Coverage contract](../../coverage/README.md)
