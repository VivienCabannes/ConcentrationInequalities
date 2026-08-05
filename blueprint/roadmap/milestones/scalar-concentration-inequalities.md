---
kind: roadmap
status: mapped
---

# Scalar concentration inequalities

[Milestone index](README.md) · [Roadmap](../README.md) · [Coverage contract](../../coverage/README.md) · [Repository scope](../../sources/repository.md)

Completed scalar sub-Gaussian and Hoeffding concentration for upper, lower, and two-sided tails of bounded independent sums, signed weighted sums, empirical means, and finite-family maxima.

## Legacy cluster metadata

- Cluster kind: `theorem`
- Legacy tier: `1`

## Provisional members

- Kernel two-sided sub-Gaussian tail bound
- Scalar two-sided sub-Gaussian tail bound
- Bounded Hoeffding inequality
- IID equal-range Hoeffding specialization
- Range-normalized Hoeffding corollary
- Weighted Hoeffding inequality
- Empirical mean Hoeffding inequality
- Finite-family maximum tail bound

## Prerequisite milestones

- [Moment-generating functions and Chernoff bounds](moment-generating-functions-and-chernoff-bounds.md)
- [Product probability and independence](product-probability-and-independence.md)

## Mathlib mapping

- Status: `partial`
- Primary file: `Mathlib/Probability/Moments/SubGaussian.lean`

### Declarations

- `ProbabilityTheory.HasSubgaussianMGF.measure_ge_le`
- `ProbabilityTheory.HasSubgaussianMGF.neg`
- `ProbabilityTheory.HasSubgaussianMGF.const_mul`
- `ProbabilityTheory.HasSubgaussianMGF.sum_of_iIndepFun`
- `ProbabilityTheory.HasSubgaussianMGF.measure_sum_ge_le_of_iIndepFun`
- `ProbabilityTheory.hasSubgaussianMGF_of_mem_Icc`

### Notes

Mathlib supplies the sub-Gaussian MGF framework, negation/scaling, bounded-variable control, and one-sided independent-sum bounds. This project supplies the kernel/scalar two-sided tail and bounded, weighted, empirical-mean, and finite-maximum assemblies.

## Source references

- `ROADMAP.md` — Current Completed Targets and Wave 0
- `COVERAGE.md` — Foundations and Scalar Bounds: DONE rows
- `Concentration/Scalar/TwoSidedSubgaussian.md` — complete target packet
- `Concentration/Scalar/BoundedHoeffding.md` — complete target packet
