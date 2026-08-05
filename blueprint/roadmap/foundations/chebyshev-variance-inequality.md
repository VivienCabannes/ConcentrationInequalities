---
kind: node
declaration: theorem
mathlib: true
---

# Chebyshev variance inequality

Let `μ` be a finite measure, let `X : Ω → ℝ` be square-integrable, and let
`c > 0`. Mathlib's variance form of Chebyshev's inequality states

\[
  \mu\{\omega : c \leq |X(\omega)-\mu[X]|\}
  \leq \operatorname{ofReal}\!\left(
    \frac{\operatorname{Var}_\mu(X)}{c^2}\right).
\]

This is `ProbabilityTheory.meas_ge_le_variance_div_sq` in
`Mathlib/Probability/Moments/Variance.lean`. Its proof applies the
second-moment Markov inequality to the centered variable and identifies the
centered second moment with the variance.

## Depends on

None.

## Proof depends on

None represented in this blueprint slice.

## Sources and planning

- [Repository source map](../../sources/repository.md)
- [Roadmap](../README.md)
- [Coverage contract](../../coverage/README.md)
