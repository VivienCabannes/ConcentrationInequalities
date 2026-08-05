---
kind: roadmap
status: mapped
---

# Gaussian distributions and processes

[Milestone index](README.md) · [Roadmap](../README.md) · [Coverage contract](../../coverage/README.md) · [Repository scope](../../sources/repository.md)

Mathlib's real and multivariate Gaussian measures, Gaussian measures on normed spaces, and Gaussian-process predicates used as distributional foundations.

## Legacy cluster metadata

- Cluster kind: `definition`
- Legacy tier: `1`

## Provisional members

- Real Gaussian probability measure
- Gaussian measure on a normed space
- Standard finite-dimensional Gaussian measure
- Multivariate Gaussian measure
- Gaussian process definition
- Linear images and finite-dimensional distributions

## Prerequisite milestones

- [Finite-dimensional metric and spectral geometry](finite-dimensional-metric-and-spectral-geometry.md)
- [Product probability and independence](product-probability-and-independence.md)

## Mathlib mapping

- Status: `in-mathlib`
- Primary file: `Mathlib/Probability/Distributions/Gaussian/Multivariate.lean`

### Declarations

- `ProbabilityTheory.gaussianReal`
- `ProbabilityTheory.IsGaussian`
- `ProbabilityTheory.stdGaussian`
- `ProbabilityTheory.multivariateGaussian`
- `ProbabilityTheory.IsGaussianProcess`

### Notes

Real, standard finite-dimensional, and multivariate Gaussian laws and Gaussian-process infrastructure are present. Lipschitz, isoperimetric, quadratic-form, and process concentration results are not.

## Source references

- `COVERAGE.md` — Gaussian, Geometric, and Quadratic Bounds and process rows
- `Mathlib/Probability/Distributions/Gaussian/Basic.lean` — IsGaussian and mapping properties
- `Mathlib/Probability/Distributions/Gaussian/Multivariate.lean` — stdGaussian and multivariateGaussian
