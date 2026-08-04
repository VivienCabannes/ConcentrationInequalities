# Cumulant-generating function

Let `(Omega, F)` be a measurable space, let `mu` be a measure on it, and let
`X : Omega -> R` be a real-valued function. The cumulant-generating function of
`X` with respect to `mu` is the function of `t in R` defined by

\[
  \operatorname{cgf}_{X,\mu}(t)
    := \log\!\left(\operatorname{mgf}_{X,\mu}(t)\right).
\]

This is `ProbabilityTheory.cgf` in
`Mathlib/Probability/Moments/Basic.lean`.
