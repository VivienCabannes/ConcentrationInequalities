---
kind: node
declaration: def
mathlib: true
---

# Moment-generating function

Let `(Omega, F)` be a measurable space, let `mu` be a measure on it, and let
`X : Omega -> R` be a real-valued function. The moment-generating function of
`X` with respect to `mu` is the function of `t in R` defined by

\[
  \operatorname{mgf}_{X,\mu}(t)
    := \int_{\Omega} \exp\bigl(t X(\omega)\bigr)\,d\mu(\omega).
\]

This is `ProbabilityTheory.mgf` in
`Mathlib/Probability/Moments/Basic.lean`.

## Depends on

None.

## Proof depends on

None: this node introduces a definition.

## Sources and planning

- [Repository source map](../../sources/repository.md)
- [Roadmap](../README.md)
- [Coverage contract](../../coverage/README.md)
