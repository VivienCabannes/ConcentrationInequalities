---
kind: roadmap
status: mapped
---

# Classical scalar variance and Chernoff refinements

[Milestone index](README.md) · [Roadmap](../README.md) · [Coverage contract](../../coverage/README.md) · [Repository scope](../../sources/repository.md)

Classical scalar refinements beyond the reused Markov, Chebyshev, and fixed-tilt Chernoff bounds: Cantelli, optimized rate-function bounds, and Bernoulli multiplicative tails.

## Legacy cluster metadata

- Cluster kind: `theorem`
- Legacy tier: `1`

## Provisional members

- Cantelli one-sided variance inequality
- Optimized MGF Chernoff bound
- Optimized CGF Chernoff bound
- Legendre-transform rate-function interface
- Bernoulli binary-KL Chernoff bound
- Multiplicative binomial Chernoff bound
- Additive Bernoulli Chernoff corollary

## Prerequisite milestones

- [Elementary probability and moment inequalities](elementary-probability-and-moment-inequalities.md)
- [Moment-generating functions and Chernoff bounds](moment-generating-functions-and-chernoff-bounds.md)

## Mathlib mapping

- Status: `partial`
- Primary file: `Mathlib/Probability/Moments/Basic.lean`

### Declarations

- `ProbabilityTheory.meas_ge_le_variance_div_sq`
- `ProbabilityTheory.measure_ge_le_exp_mul_mgf`
- `ProbabilityTheory.measure_ge_le_exp_cgf`
- `InformationTheory.klFun`

### Notes

Mathlib has Chebyshev, fixed-tilt MGF/CGF Chernoff bounds, and binary KL infrastructure. Cantelli, optimization over tilts, and the standard multiplicative Bernoulli assemblies are absent.

## Source references

- `ROADMAP.md` — Wave 0: Scalar Baseline and Catalog Adapters
- `COVERAGE.md` — Foundations and Scalar Bounds: Cantelli, optimized Chernoff, and Bernoulli rows
