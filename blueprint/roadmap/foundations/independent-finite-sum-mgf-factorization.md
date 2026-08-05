---
kind: node
declaration: theorem
mathlib: true
---

# Independent finite-sum MGF factorization

Let `mu` be a measure on a measurable space `Omega`, let `I` be an index type,
and let `(X_i)_(i in I)` be a family of measurable functions from `Omega` to
`R`. If the family is independent with respect to `mu`, then for every finite
set `s` of indices and every `t in R`,

\[
  \operatorname{mgf}_{\sum_{i\in s} X_i,\mu}(t)
    = \prod_{i\in s} \operatorname{mgf}_{X_i,\mu}(t).
\]

This is `ProbabilityTheory.iIndepFun.mgf_sum` in
`Mathlib/Probability/Moments/Basic.lean`. The variant
`ProbabilityTheory.iIndepFun.mgf_sum₀` gives the same identity when every
`X_i` is only almost everywhere measurable with respect to `mu`.

## Depends on

- [Moment-generating function](moment-generating-function.md)

## Proof depends on

- [Binary independent-sum MGF factorization](binary-independent-sum-mgf-factorization.md)

## Sources and planning

- [Repository source map](../../sources/repository.md)
- [Roadmap](../README.md)
- [Coverage contract](../../coverage/README.md)
