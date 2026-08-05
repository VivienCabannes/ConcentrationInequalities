---
kind: node
declaration: theorem
statement: formalized
proof: formalized
lean: ProbabilityTheory.Kernel.HasSubgaussianMGF.measure_abs_ge_le
---

# Kernel two-sided sub-Gaussian tail bound

Let `kappa` be a kernel from a measurable space `Omega'` to a measurable
space `Omega`, let `nu` be a measure on `Omega'`, and let
`X : Omega -> R`. Suppose that `X` has a sub-Gaussian moment-generating
function with parameter `c >= 0` relative to `kappa` and `nu`. Then, for every
`epsilon >= 0`, for `nu`-almost every `omega'`,

\[
  (\kappa(\omega'))_{\mathbb R}
    \{\omega : \epsilon \le |X(\omega)|\}
  \le 2\exp\!\left(-\frac{\epsilon^2}{2c}\right).
\]

The quotient is interpreted using Lean's totalized division on the real
numbers. In particular, when `c=0`, the right-hand side is `2`.

## Proof

The sub-Gaussian MGF condition is preserved when `X` is replaced by `-X`. For
`c>0`, combining the quadratic MGF estimate with the upper-tail MGF Chernoff
bound and choosing `t=epsilon/c` gives, outside a `nu`-null set,

\[
  (\kappa(\omega'))_{\mathbb R}\{X \ge \epsilon\}
  \le \exp\!\left(-\frac{\epsilon^2}{2c}\right)
\]

and the same estimate for `-X`. When `c=0`, each one-sided right-hand side is
`1` under totalized division; the bound follows by comparing the event with
the kernel's total mass, which the MGF condition bounds by `1`. Intersecting
the two full-measure sets makes both one-sided estimates hold simultaneously.
Since

\[
  \{\omega : \epsilon \le |X(\omega)|\}
  = \{\omega : \epsilon \le X(\omega)\}
      \cup \{\omega : \epsilon \le -X(\omega)\},
\]

finite subadditivity of the real-valued measure gives the claimed factor of
two.

The exact two-sided declaration is
`ProbabilityTheory.Kernel.HasSubgaussianMGF.measure_abs_ge_le` in this
project's `Concentration/Scalar/TwoSidedSubgaussian.lean`. The one-sided bound
and negation closure it uses are
`ProbabilityTheory.Kernel.HasSubgaussianMGF.measure_ge_le` and
`ProbabilityTheory.Kernel.HasSubgaussianMGF.neg` in
`Mathlib/Probability/Moments/SubGaussian.lean`.

## Depends on

None represented in this blueprint slice.

## Proof depends on

- [Upper-tail MGF Chernoff bound](../foundations/upper-tail-mgf-chernoff-bound.md)

## Sources and planning

- [Repository source map](../../sources/repository.md)
- [Roadmap](../README.md)
- [Coverage contract](../../coverage/README.md)
