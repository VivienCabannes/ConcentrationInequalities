# Upper-tail CGF Chernoff bound

Let `mu` be a finite measure on a measurable space `Omega`, let
`X : Omega -> R`, and let `epsilon, t in R`. If `0 <= t` and the function

\[
  \omega \longmapsto \exp\bigl(t X(\omega)\bigr)
\]

is integrable with respect to `mu`, then

\[
  \mu_{\mathbb R}\{\omega : \epsilon \le X(\omega)\}
    \le \exp\!\left(-t\epsilon + \operatorname{cgf}_{X,\mu}(t)\right),
\]

where `mu_R` denotes the real value of the finite measure of the event.

This is `ProbabilityTheory.measure_ge_le_exp_cgf` in
`Mathlib/Probability/Moments/Basic.lean`.
