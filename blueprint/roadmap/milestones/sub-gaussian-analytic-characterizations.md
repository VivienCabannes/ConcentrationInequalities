---
kind: roadmap
status: mapped
---

# Sub-Gaussian analytic characterizations

[Milestone index](README.md) · [Roadmap](../README.md) · [Coverage contract](../../coverage/README.md) · [Repository scope](../../sources/repository.md)

Equivalent analytic formulations and consequences of sub-Gaussian behavior through MGF bounds, tails, moments, variance, exponential-square integrability, and square/product control.

## Legacy cluster metadata

- Cluster kind: `theorem`
- Legacy tier: `1`

## Provisional members

- Sub-Gaussian variance bound
- Sub-Gaussian tail moment identity
- Sub-Gaussian moment growth
- Gamma integral bound for real moment exponents
- Exponential-square integrability from tails or moments
- Centered MGF bound from exponential-square integrability
- Sub-Gaussian characterization package
- Sub-Gaussian square is sub-exponential
- Product of sub-Gaussian variables is sub-exponential

## Prerequisite milestones

- [Scalar concentration inequalities](scalar-concentration-inequalities.md)
- [Elementary probability and moment inequalities](elementary-probability-and-moment-inequalities.md)
- [Tail integration and special functions](tail-integration-and-special-functions.md)

## Mathlib mapping

- Status: `partial`
- Primary file: `Mathlib/Probability/Moments/SubGaussian.lean`

### Declarations

- `ProbabilityTheory.HasSubgaussianMGF`
- `ProbabilityTheory.HasSubgaussianMGF.cgf_le`
- `ProbabilityTheory.HasSubgaussianMGF.measure_ge_le`
- `ProbabilityTheory.HasSubgaussianMGF.memLp`

### Notes

The pinned file develops MGF concentration and records broader tail, moment, and exponential-square equivalences as future work; layer-cake and Gamma integral APIs provide analytic prerequisites.

## Source references

- `ROADMAP.md` — Wave 1: Light-Tailed Scalar Calculus
- `COVERAGE.md` — Tail-Class Calculus: sub-Gaussian equivalences row
- `Mathlib/Probability/Moments/SubGaussian.lean` — module documentation and TODOs
