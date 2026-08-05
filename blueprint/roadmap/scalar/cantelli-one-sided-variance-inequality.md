---
kind: node
declaration: theorem
statement: formalized
proof: formalized
lean: ProbabilityTheory.measure_sub_integral_ge_le_variance_div_add_sq
---

# Cantelli one-sided variance inequality

Let `mu` be a probability measure on a measurable space `Omega`, and let
`X : Omega -> R` be square-integrable. For every `epsilon > 0`,

\[
  \mu_{\mathbb R}\{\omega : \epsilon \le X(\omega)-\mu[X]\}
  \le
  \frac{\operatorname{Var}_\mu(X)}
       {\operatorname{Var}_\mu(X)+\epsilon^2}.
\]

The strict positivity assumption is necessary for this totalized-division
statement: at `epsilon = 0`, both the numerator and denominator can vanish
while the event has probability one.

## Proof

Write `v = Var[X; mu]`, `Y = X - mu[X]`, and choose the optimizing shift
`a = v / epsilon`. Variance nonnegativity and `epsilon > 0` give `a >= 0`.
Square integrability implies that `(Y + a)^2` is integrable, and centering plus
the variance integral identity gives

\[
  \int (Y+a)^2\,d\mu = v+a^2.
\]

On the event `epsilon <= Y`, both shifted quantities are nonnegative and
`(epsilon + a)^2 <= (Y + a)^2`. Apply the real-valued Markov inequality to the
nonnegative square, use monotonicity for the event inclusion, and divide by
the positive threshold `(epsilon + a)^2`. Substituting `a = v / epsilon` and
normalizing the resulting rational expression yields
`v / (v + epsilon^2)`.

The exact declaration is
`ProbabilityTheory.measure_sub_integral_ge_le_variance_div_add_sq` in
`Concentration/Scalar/Cantelli.lean`. It uses Mathlib's variance integral
identity, variance nonnegativity, `MemLp` square-integrability API, real Markov
inequality, and real-measure monotonicity.

## Depends on

None represented in this blueprint slice.

## Proof depends on

- [Chebyshev variance inequality](../foundations/chebyshev-variance-inequality.md)

## Sources and planning

- [Repository source map](../../sources/repository.md)
- [Roadmap](../README.md)
- [Coverage contract](../../coverage/README.md)
