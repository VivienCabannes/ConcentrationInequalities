---
kind: node
declaration: theorem
statement: formalized
proof: formalized
lean: ProbabilityTheory.measure_empirical_mean_sub_integral_le_neg_le_of_iIndepFun_of_mem_Icc
---

# Empirical-mean Hoeffding lower-tail inequality

Let `s` be a nonempty finite set of indices, write `n = |s|`, and suppose the
independent variables `X_i` are almost everywhere measurable and almost surely
in `[a_i,b_i]`. Then, for every `epsilon >= 0`,

\[
  \mu_{\mathbb R}\left\{\omega:
    \frac1n\sum_{i\in s}(X_i(\omega)-\mu[X_i])\le-\epsilon\right\}
  \le \exp\!\left(
    -\frac{2n^2\epsilon^2}{\sum_{i\in s}(b_i-a_i)^2}\right).
\]

## Proof

Apply the weighted lower-tail Hoeffding inequality with every weight equal to
`1/n`. Nonemptiness gives `n != 0`, and simplifying the weighted squared-range
sum produces the displayed exponent.

The declaration is
`ProbabilityTheory.measure_empirical_mean_sub_integral_le_neg_le_of_iIndepFun_of_mem_Icc`.

## Depends on

None represented in this blueprint slice.

## Proof depends on

- [Weighted Hoeffding lower-tail inequality](weighted-hoeffding-lower-tail.md)

## Sources and planning

- [Repository source map](../../sources/repository.md)
- [Roadmap](../README.md)
- [Coverage contract](../../coverage/README.md)
