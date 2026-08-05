---
kind: roadmap
status: mapped
---

# Finite-dimensional vector concentration

[Milestone index](README.md) · [Roadmap](../README.md) · [Coverage contract](../../coverage/README.md) · [Repository scope](../../sources/repository.md)

Weak-to-strong concentration for finite-dimensional random vectors, including norm tails from directional control, expected norms, empirical means, and a later Hilbert/Banach representative.

## Legacy cluster metadata

- Cluster kind: `theorem`
- Legacy tier: `1`

## Provisional members

- Weakly sub-Gaussian random vector
- Directional sub-Gaussian scaling
- Vector norm tail via a finite net
- Expected vector norm bound
- Sub-Gaussian empirical mean norm bound
- Pinelis-type Hilbert or Banach norm concentration representative

## Prerequisite milestones

- [Scalar concentration inequalities](scalar-concentration-inequalities.md)
- [Sub-Gaussian analytic characterizations](sub-gaussian-analytic-characterizations.md)
- [Metric entropy and finite nets](metric-entropy-and-finite-nets.md)
- [Tail integration and special functions](tail-integration-and-special-functions.md)

## Mathlib mapping

- Status: `partial`
- Primary file: Not recorded in the legacy graph.

### Declarations

- `ProbabilityTheory.HasSubgaussianMGF.measure_ge_le`
- `Metric.coveringNumber`
- `Metric.finite_minimalCover`

### Notes

Mathlib has finite-dimensional inner-product and compactness infrastructure but no weak-to-strong random-vector concentration package.

## Source references

- `ROADMAP.md` — Wave 4: Vectors, Empirical Processes, and Covariance
- `COVERAGE.md` — Vectors and Covariance: vector rows
- `sources/RepositoryScope.md` — Included canonical vector and covariance families
