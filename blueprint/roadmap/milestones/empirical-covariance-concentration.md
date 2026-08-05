---
kind: roadmap
status: mapped
---

# Empirical covariance concentration

[Milestone index](README.md) · [Roadmap](../README.md) · [Coverage contract](../../coverage/README.md) · [Repository scope](../../sources/repository.md)

Operator-norm concentration of empirical covariance for bounded finite-dimensional random vectors, through rank-one identities, scalar Bernstein, and a quadratic-form net reduction.

## Legacy cluster metadata

- Cluster kind: `theorem`
- Legacy tier: `1`

## Provisional members

- Rank-one operator norm identity
- Empirical covariance quadratic-form identity
- Fixed-direction bounded covariance Bernstein bound
- Empirical covariance spectral norm via a net
- Bounded-vector covariance sample-complexity bound

## Prerequisite milestones

- [Product probability and independence](product-probability-and-independence.md)
- [Scalar Bernstein concentration](scalar-bernstein-concentration.md)
- [Metric entropy and finite nets](metric-entropy-and-finite-nets.md)
- [Finite-dimensional metric and spectral geometry](finite-dimensional-metric-and-spectral-geometry.md)

## Mathlib mapping

- Status: `partial`
- Primary file: `Mathlib/Probability/Moments/CovarianceBilin.lean`

### Declarations

- `ProbabilityTheory.covarianceBilin`
- `ProbabilityTheory.covarianceOperator`
- `InnerProductSpace.rankOne`
- `InnerProductSpace.norm_rankOne`
- `ContinuousLinearMap.norm_eq_iSup_rayleighQuotient`

### Notes

Covariance operators and rank-one norm identities exist, but bounded finite-sample operator-norm concentration and the required net assembly are absent. The sub-Gaussian extension is separated into its own dependent cluster.

## Source references

- `ROADMAP.md` — Wave 4: bounded covariance before sub-Gaussian covariance
- `COVERAGE.md` — Vectors and Covariance: bounded empirical covariance row
- `Mathlib/Probability/Moments` — covariance and moment APIs
