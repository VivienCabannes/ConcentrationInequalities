---
kind: node
declaration: theorem
mathlib: true
---

# Lower-tail MGF Chernoff bound

Let `mu` be a finite measure on a measurable space `Omega`, let
`X : Omega -> R`, and let `epsilon, t in R`. If `t <= 0` and the function

\[
  \omega \longmapsto \exp\bigl(t X(\omega)\bigr)
\]

is integrable with respect to `mu`, then

\[
  \mu_{\mathbb R}\{\omega : X(\omega) \le \epsilon\}
    \le \exp(-t\epsilon)\,\operatorname{mgf}_{X,\mu}(t),
\]

where `mu_R` denotes the real value of the finite measure of the event.

This is `ProbabilityTheory.measure_le_le_exp_mul_mgf` in
`Mathlib/Probability/Moments/Basic.lean`.

## Depends on

- [Moment-generating function](moment-generating-function.md)

## Proof depends on

- [Upper-tail MGF Chernoff bound](upper-tail-mgf-chernoff-bound.md)

## Sources and planning

- [Repository source map](../../sources/repository.md)
- [Roadmap](../README.md)
- [Coverage contract](../../coverage/README.md)
