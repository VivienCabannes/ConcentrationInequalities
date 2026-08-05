---
kind: node
declaration: theorem
mathlib: true
---

# Independent finite-sum CGF additivity

Let `mu` be a measure on a measurable space `Omega`, let `I` be an index type,
and let `(X_i)_(i in I)` be a family of measurable functions from `Omega` to
`R`. Suppose the family is independent with respect to `mu`. Fix a finite set
`s` of indices and `t in R`, and assume that

\[
  \omega \longmapsto \exp\bigl(t X_i(\omega)\bigr)
\]

is integrable with respect to `mu` for every `i in s`. Then

\[
  \operatorname{cgf}_{\sum_{i\in s} X_i,\mu}(t)
    = \sum_{i\in s} \operatorname{cgf}_{X_i,\mu}(t).
\]

This is `ProbabilityTheory.iIndepFun.cgf_sum` in
`Mathlib/Probability/Moments/Basic.lean`. The variant
`ProbabilityTheory.iIndepFun.cgf_sum₀` replaces measurability of each `X_i`
with almost-everywhere measurability with respect to `mu`.

## Depends on

- [Cumulant-generating function](cumulant-generating-function.md)

## Proof depends on

- [Independent finite-sum MGF factorization](independent-finite-sum-mgf-factorization.md)

## Sources and planning

- [Repository source map](../../sources/repository.md)
- [Roadmap](../README.md)
- [Coverage contract](../../coverage/README.md)
