---
kind: roadmap
status: mapped
---

# Sub-Gaussian empirical covariance concentration

[Milestone index](README.md) · [Roadmap](../README.md) · [Coverage contract](../../coverage/README.md) · [Repository scope](../../sources/repository.md)

Operator-norm concentration and sample-complexity bounds for empirical covariance of finite-dimensional sub-Gaussian random vectors.

## Legacy cluster metadata

- Cluster kind: `theorem`
- Legacy tier: `1`

## Provisional members

- Sub-Gaussian directional square control
- Uniform fixed-direction covariance deviation
- Sub-Gaussian covariance spectral-norm bound
- Effective-rank covariance refinement
- Isotropic covariance sample-complexity corollary

## Prerequisite milestones

- [Sub-Gaussian analytic characterizations](sub-gaussian-analytic-characterizations.md)
- [Scalar Bernstein concentration](scalar-bernstein-concentration.md)
- [Metric entropy and finite nets](metric-entropy-and-finite-nets.md)
- [Product probability and independence](product-probability-and-independence.md)
- [Finite-dimensional metric and spectral geometry](finite-dimensional-metric-and-spectral-geometry.md)

## Mathlib mapping

- Status: `partial`
- Primary file: `Mathlib/Probability/Moments/CovarianceBilin.lean`

### Declarations

- `ProbabilityTheory.covarianceOperator`
- `InnerProductSpace.rankOne`
- `InnerProductSpace.norm_rankOne`
- `ProbabilityTheory.HasSubgaussianMGF`

### Notes

Covariance operators, rank-one maps, and scalar sub-Gaussian MGF control exist. Finite-sample sub-Gaussian covariance concentration and effective-rank refinements are absent.

## Source references

- `ROADMAP.md` — Wave 4: covariance ordering
- `COVERAGE.md` — Vectors and Covariance: sub-Gaussian empirical covariance row
