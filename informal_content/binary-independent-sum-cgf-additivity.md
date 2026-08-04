# Binary independent-sum CGF additivity

Let `mu` be a measure on a measurable space `Omega`, let
`X, Y : Omega -> R`, and fix `t in R`. Suppose that `X` and `Y` are independent
with respect to `mu` and that both functions

\[
  \omega \longmapsto \exp\bigl(t X(\omega)\bigr)
  \quad\text{and}\quad
  \omega \longmapsto \exp\bigl(t Y(\omega)\bigr)
\]

are integrable with respect to `mu`. Then

\[
  \operatorname{cgf}_{X+Y,\mu}(t)
    = \operatorname{cgf}_{X,\mu}(t)
      + \operatorname{cgf}_{Y,\mu}(t).
\]

This is `ProbabilityTheory.IndepFun.cgf_add` in
`Mathlib/Probability/Moments/Basic.lean`.
