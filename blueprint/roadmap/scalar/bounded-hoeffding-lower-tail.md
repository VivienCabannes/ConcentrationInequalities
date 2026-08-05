---
kind: node
declaration: theorem
statement: formalized
proof: formalized
lean: ProbabilityTheory.measure_sum_sub_integral_le_neg_le_of_iIndepFun_of_mem_Icc
---

# Bounded Hoeffding lower-tail inequality

Let `mu` be a measure on a measurable space `Omega`, let `s` be a finite set
of indices, and let `X_i : Omega -> R` be independent relative to `mu`.
Suppose every `X_i`, for `i in s`, is almost everywhere measurable and lies
in `[a_i,b_i]` almost surely. Then, for every `epsilon >= 0`,

\[
  \mu_{\mathbb R}\left\{\omega:
    \sum_{i\in s}(X_i(\omega)-\mu[X_i])\le-\epsilon\right\}
  \le \exp\!\left(
    -\frac{2\epsilon^2}{\sum_{i\in s}(b_i-a_i)^2}\right).
\]

## Proof

Center the variables and combine their bounded-variable sub-Gaussian MGF
bounds using independence. Negation preserves the resulting sub-Gaussian
parameter. Its upper-tail estimate at `epsilon` is exactly the displayed
lower-tail event. Normalizing the parameter gives the stated constant.

The declaration is
`ProbabilityTheory.measure_sum_sub_integral_le_neg_le_of_iIndepFun_of_mem_Icc`.

## Depends on

None represented in this blueprint slice.

## Proof depends on

- [Independent finite-sum MGF factorization](../foundations/independent-finite-sum-mgf-factorization.md)
- [Lower-tail MGF Chernoff bound](../foundations/lower-tail-mgf-chernoff-bound.md)

## Sources and planning

- [Repository source map](../../sources/repository.md)
- [Roadmap](../README.md)
- [Coverage contract](../../coverage/README.md)
