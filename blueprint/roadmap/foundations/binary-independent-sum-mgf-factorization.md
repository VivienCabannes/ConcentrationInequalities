---
kind: node
declaration: theorem
mathlib: true
---

# Binary independent-sum MGF factorization

Let `mu` be a measure on a measurable space `Omega`, let
`X, Y : Omega -> R`, and fix `t in R`. Suppose that `X` and `Y` are independent
with respect to `mu` and that both functions

\[
  \omega \longmapsto \exp\bigl(t X(\omega)\bigr)
  \quad\text{and}\quad
  \omega \longmapsto \exp\bigl(t Y(\omega)\bigr)
\]

are almost everywhere strongly measurable with respect to `mu`. Then

\[
  \operatorname{mgf}_{X+Y,\mu}(t)
    = \operatorname{mgf}_{X,\mu}(t)\,
      \operatorname{mgf}_{Y,\mu}(t).
\]

The primary declaration is `ProbabilityTheory.IndepFun.mgf_add`; the variant
assuming that the variables themselves are almost everywhere strongly
measurable is `ProbabilityTheory.IndepFun.mgf_add'`. Both are in
`Mathlib/Probability/Moments/Basic.lean`.

## Depends on

- [Moment-generating function](moment-generating-function.md)

## Proof depends on

None represented in this blueprint slice.

## Sources and planning

- [Repository source map](../../sources/repository.md)
- [Roadmap](../README.md)
- [Coverage contract](../../coverage/README.md)
