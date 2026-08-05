---
kind: roadmap
status: mapped
---

# Quadratic-form and chaos concentration

[Milestone index](README.md) · [Roadmap](../README.md) · [Coverage contract](../../coverage/README.md) · [Repository scope](../../sources/repository.md)

Concentration of Gaussian and sub-Gaussian quadratic forms, including chi-square/Laurent-Massart and Hanson-Wright bounds, with one later higher-order-chaos representative.

## Legacy cluster metadata

- Cluster kind: `theorem`
- Legacy tier: `1`

## Provisional members

- Chi-square MGF identity
- Laurent-Massart upper tail
- Laurent-Massart lower tail
- Centered sub-Gaussian square is sub-exponential
- Decoupling of an off-diagonal quadratic form
- Hanson-Wright inequality
- Higher-order chaos representative

## Prerequisite milestones

- [Gaussian distributions and processes](gaussian-distributions-and-processes.md)
- [Sub-Gaussian analytic characterizations](sub-gaussian-analytic-characterizations.md)
- [Scalar Bernstein concentration](scalar-bernstein-concentration.md)
- [Metric entropy and finite nets](metric-entropy-and-finite-nets.md)

## Mathlib mapping

- Status: `partial`
- Primary file: `Mathlib/Probability/Distributions/Gaussian/Basic.lean`

### Declarations

- `ProbabilityTheory.IsGaussian`
- `ProbabilityTheory.HasSubgaussianMGF`
- `InnerProductSpace.rankOne`
- `ContinuousLinearMap.norm_eq_iSup_rayleighQuotient`

### Notes

Gaussian distributions, sub-Gaussian MGF control, finite-dimensional operators, and moment infrastructure exist, but no Laurent-Massart or Hanson-Wright concentration theorem was found.

## Source references

- `ROADMAP.md` — Wave 3: Gaussian, Quadratic, and Finite-Population Bounds
- `COVERAGE.md` — Gaussian, Geometric, and Quadratic Bounds: chi-square, Hanson-Wright, and chaos rows
