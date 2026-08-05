---
kind: node
declaration: theorem
mathlib: true
---

# Lower-tail CGF Chernoff bound

Let `mu` be a finite measure on a measurable space `Omega`, let
`X : Omega -> R`, and let `epsilon, t in R`. If `t <= 0` and the function

\[
  \omega \longmapsto \exp\bigl(t X(\omega)\bigr)
\]

is integrable with respect to `mu`, then

\[
  \mu_{\mathbb R}\{\omega : X(\omega) \le \epsilon\}
    \le \exp\!\left(-t\epsilon + \operatorname{cgf}_{X,\mu}(t)\right),
\]

where `mu_R` denotes the real value of the finite measure of the event.

This is `ProbabilityTheory.measure_le_le_exp_cgf` in
`Mathlib/Probability/Moments/Basic.lean`.

## Depends on

- [Cumulant-generating function](cumulant-generating-function.md)

## Proof depends on

- [Lower-tail MGF Chernoff bound](lower-tail-mgf-chernoff-bound.md)

## Sources and planning

- [Repository source map](../../sources/repository.md)
- [Roadmap](../README.md)
- [Coverage contract](../../coverage/README.md)
