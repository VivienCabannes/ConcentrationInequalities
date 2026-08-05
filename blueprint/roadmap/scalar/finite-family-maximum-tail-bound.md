---
kind: node
declaration: theorem
statement: formalized
proof: formalized
lean: ProbabilityTheory.HasSubgaussianMGF.measure_finset_sup_abs_ge_le
---

# Finite-family maximum tail bound

Let `mu` be a measure on a measurable space `Omega`, let `s` be a nonempty
finite set of indices, and let `X_i : Omega -> R`. Suppose that, for every
`i in s`, the function `X_i` has a sub-Gaussian moment-generating function
relative to `mu` with parameter `c_i >= 0`. Define

\[
  M_s(\omega)=\max_{i\in s}|X_i(\omega)|.
\]

The nonemptiness of `s` makes this finite maximum well-defined. Cardinalities
in the estimates below are coerced to `R`.

Then, for every `epsilon >= 0`,

\[
  \mu_{\mathbb R}\{\omega : \epsilon\le M_s(\omega)\}
  \le
  \sum_{i\in s}2\exp\!\left(-\frac{\epsilon^2}{2c_i}\right).
\]

If all parameters equal `c`, this simplifies to

\[
  2|s|\exp\!\left(-\frac{\epsilon^2}{2c}\right).
\]

## Proof

The sub-Gaussian MGF assumption makes every `X_i`, and hence the finite maximum
`M_s`, almost everywhere measurable. Pointwise, the finite-supremum
characterization gives the event identity

\[
  \{\omega : \epsilon\le M_s(\omega)\}
  =\bigcup_{i\in s}\{\omega : \epsilon\le |X_i(\omega)|\}.
\]

This is the set-theoretic form of `Finset.le_sup'_iff`. The finite-union bound
`MeasureTheory.measureReal_biUnion_finset_le` bounds its real-valued measure by
the sum of the measures of these events; it does not require an additional
measurability hypothesis. Apply the scalar two-sided sub-Gaussian tail bound
to each summand. If all `c_i` equal `c`, the finite sum is the cardinality of
`s` times its common summand, which gives the second display. No independence
assumption is needed. When some `c_i=0`, the formula uses real division by
zero, so that summand is `2*exp(0)` and the same proof still applies.

## Depends on

None represented in this blueprint slice.

## Proof depends on

- [Scalar two-sided sub-Gaussian tail bound](scalar-two-sided-sub-gaussian-tail-bound.md)

## Sources and planning

- [Repository source map](../../sources/repository.md)
- [Roadmap](../README.md)
- [Coverage contract](../../coverage/README.md)
