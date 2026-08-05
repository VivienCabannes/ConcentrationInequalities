---
kind: node
declaration: theorem
statement: formalized
proof: formalized
lean: ProbabilityTheory.measure_weighted_sum_sub_integral_ge_le_of_iIndepFun_of_mem_Icc
---

# Weighted Hoeffding inequality

Let `mu` be a measure on a measurable space `Omega`, let `s` be a finite set
of indices, and let `X_i : Omega -> R` be an independent family relative to
`mu`. For every `i in s`, suppose that `X_i` is almost everywhere measurable
and belongs to `[a_i,b_i]` almost surely. Let `w_i` be arbitrary real weights.
Then, for every `epsilon >= 0`,

\[
  \mu_{\mathbb R}
    \left\{\omega : \epsilon \le
      \sum_{i\in s}w_i\bigl(X_i(\omega)-\mu[X_i]\bigr)\right\}
  \le
  \exp\!\left(
    -\frac{2\epsilon^2}
      {\sum_{i\in s}w_i^2(b_i-a_i)^2}
  \right).
\]

## Proof

Set `Y_i = w_i X_i`. Measurable scalar multiplication preserves independence
and almost-everywhere measurability. Almost surely, `Y_i` lies between

\[
  A_i=\min(w_i a_i,w_i b_i)
  \quad\text{and}\quad
  B_i=\max(w_i a_i,w_i b_i).
\]

Apply the bounded Hoeffding inequality to the family `Y_i`. Linearity of the
integral identifies its centered sum with
`sum_{i in s} w_i (X_i-mu[X_i])`. Finally,

\[
  (B_i-A_i)^2=w_i^2(b_i-a_i)^2,
\]

so the denominator in the resulting bound is exactly the one displayed
above. Thus no sign restriction on the weights is needed. If the total
weighted squared range is zero, division is interpreted in `R`, where
division by zero is zero; the right-hand side is then `exp(0)=1`, as in the
bounded Hoeffding inequality.

The declaration is
`ProbabilityTheory.measure_weighted_sum_sub_integral_ge_le_of_iIndepFun_of_mem_Icc`.

## Depends on

None represented in this blueprint slice.

## Proof depends on

- [Bounded Hoeffding inequality](bounded-hoeffding-inequality.md)

## Sources and planning

- [Repository source map](../../sources/repository.md)
- [Roadmap](../README.md)
- [Coverage contract](../../coverage/README.md)
