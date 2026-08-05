---
kind: node
declaration: theorem
statement: formalized
proof: formalized
lean: ProbabilityTheory.measure_weighted_sum_sub_integral_le_neg_le_of_iIndepFun_of_mem_Icc
---

# Weighted Hoeffding lower-tail inequality

Let `X_i` be independent, almost everywhere measurable, and almost surely in
`[a_i,b_i]` for `i` in a finite set `s`. For arbitrary real weights `w_i` and
every `epsilon >= 0`,

\[
  \mu_{\mathbb R}\left\{\omega:
    \sum_{i\in s}w_i(X_i(\omega)-\mu[X_i])\le-\epsilon\right\}
  \le \exp\!\left(
    -\frac{2\epsilon^2}
      {\sum_{i\in s}w_i^2(b_i-a_i)^2}\right).
\]

## Proof

Apply the upper-tail weighted Hoeffding inequality with weights `-w_i`.
The resulting event is the displayed lower tail, while
`(-w_i)^2 = w_i^2` leaves the denominator unchanged.

The declaration is
`ProbabilityTheory.measure_weighted_sum_sub_integral_le_neg_le_of_iIndepFun_of_mem_Icc`.

## Depends on

None represented in this blueprint slice.

## Proof depends on

- [Weighted Hoeffding inequality](weighted-hoeffding-inequality.md)

## Sources and planning

- [Repository source map](../../sources/repository.md)
- [Roadmap](../README.md)
- [Coverage contract](../../coverage/README.md)
