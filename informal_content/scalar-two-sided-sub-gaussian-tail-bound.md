# Scalar two-sided sub-Gaussian tail bound

Let `mu` be a measure on a measurable space `Omega`, and let
`X : Omega -> R` have a sub-Gaussian moment-generating function with parameter
`c >= 0` relative to `mu`. For every `epsilon >= 0`,

\[
  \mu_{\mathbb R}\{\omega : \epsilon \le |X(\omega)|\}
  \le 2\exp\!\left(-\frac{\epsilon^2}{2c}\right).
\]

The quotient uses Lean's totalized real division, so the right-hand side is
`2` when `c=0`.

## Proof

Regard `mu` as the constant kernel over a one-point base space. The scalar
sub-Gaussian MGF condition is equivalent to the corresponding kernel
condition. The kernel two-sided sub-Gaussian tail bound then reduces to the
displayed inequality.

The exact scalar declaration is
`ProbabilityTheory.HasSubgaussianMGF.measure_abs_ge_le` in this project's
`Concentration/Scalar/TwoSidedSubgaussian.lean`. The constant-kernel
equivalence `ProbabilityTheory.HasSubgaussianMGF_iff_kernel` is in
`Mathlib/Probability/Moments/SubGaussian.lean`.
