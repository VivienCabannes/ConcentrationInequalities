---
kind: roadmap
status: mapped
---

# Gaussian and geometric concentration

[Milestone index](README.md) · [Roadmap](../README.md) · [Coverage contract](../../coverage/README.md) · [Repository scope](../../sources/repository.md)

Finite-dimensional concentration of Lipschitz functions under Gaussian measure and standard isoperimetric consequences for Gaussian space and Euclidean spheres.

## Legacy cluster metadata

- Cluster kind: `theorem`
- Legacy tier: `1`

## Provisional members

- Gaussian concentration for Lipschitz functions
- Gaussian set-enlargement inequality
- One-sided and two-sided Gaussian Lipschitz tails
- Gaussian Poincare representative if needed
- Finite-dimensional Levy lemma
- Concentration of Lipschitz functions on the sphere

## Prerequisite milestones

- [Gaussian distributions and processes](gaussian-distributions-and-processes.md)
- [Finite-dimensional metric and spectral geometry](finite-dimensional-metric-and-spectral-geometry.md)
- [Moment-generating functions and Chernoff bounds](moment-generating-functions-and-chernoff-bounds.md)

## Mathlib mapping

- Status: `partial`
- Primary file: `Mathlib/Probability/Distributions/Gaussian/Fernique.lean`

### Declarations

- `ProbabilityTheory.stdGaussian`
- `ProbabilityTheory.multivariateGaussian`
- `ProbabilityTheory.IsGaussian`
- `ProbabilityTheory.IsGaussian.exists_integrable_exp_sq`

### Notes

Gaussian laws, finite-dimensional geometry, and Fernique exponential-square integrability exist. Gaussian Lipschitz/isoperimetric and sphere concentration theorems were not found.

## Source references

- `ROADMAP.md` — Wave 3: Gaussian, Quadratic, and Finite-Population Bounds
- `COVERAGE.md` — Gaussian, Geometric, and Quadratic Bounds: Gaussian and sphere rows
