---
kind: node
declaration: theorem
statement: formalized
proof: formalized
lean: ProbabilityTheory.measure_empirical_mean_sub_integral_ge_le_of_iIndepFun_of_mem_Icc, ProbabilityTheory.measure_empirical_mean_sub_integral_ge_le_of_iIndepFun_of_mem_Icc_const
---

# Empirical mean Hoeffding inequality

Let `mu` be a measure on a measurable space `Omega`, let `s` be a nonempty
finite set of indices, and let `X_i : Omega -> R` be an independent family
relative to `mu`. For every `i in s`, suppose that `X_i` is almost everywhere
measurable and belongs to `[a_i,b_i]` almost surely. Write `n` for the
cardinality of `s`, with `n` coerced to `R` in the formulas below. Then, for
every `epsilon >= 0`,

\[
  \mu_{\mathbb R}
    \left\{\omega : \epsilon \le
      \frac1n\sum_{i\in s}
        \bigl(X_i(\omega)-\mu[X_i]\bigr)\right\}
  \le
  \exp\!\left(
    -\frac{2n^2\epsilon^2}{\sum_{i\in s}(b_i-a_i)^2}
  \right).
\]

In particular, if every variable lies almost surely in the same interval
`[a,b]`, the right-hand side is

\[
  \exp\!\left(-\frac{2n\epsilon^2}{(b-a)^2}\right).
\]

## Proof

Apply the weighted Hoeffding inequality with the constant weight `w_i=1/n`.
Nonemptiness gives `n>0`, so this real weight is well-defined and nonzero. Its
weighted-range denominator becomes

\[
  \sum_{i\in s}\frac{(b_i-a_i)^2}{n^2}
  =\frac1{n^2}\sum_{i\in s}(b_i-a_i)^2.
\]

Substitution yields the first estimate. When all ranges are `[a,b]`, the sum
of squared widths is `n(b-a)^2`, giving the stated specialization. These
identities remain valid when the sum of squared widths is zero: real division
by zero is zero, so both displayed right-hand sides reduce to `exp(0)=1`.

The public declarations are
`ProbabilityTheory.measure_empirical_mean_sub_integral_ge_le_of_iIndepFun_of_mem_Icc`
and
`ProbabilityTheory.measure_empirical_mean_sub_integral_ge_le_of_iIndepFun_of_mem_Icc_const`.

## Depends on

None represented in this blueprint slice.

## Proof depends on

- [Weighted Hoeffding inequality](weighted-hoeffding-inequality.md)

## Sources and planning

- [Repository source map](../../sources/repository.md)
- [Roadmap](../README.md)
- [Coverage contract](../../coverage/README.md)
