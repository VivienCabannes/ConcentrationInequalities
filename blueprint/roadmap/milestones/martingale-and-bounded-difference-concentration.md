---
kind: roadmap
status: mapped
---

# Martingale and bounded-difference concentration

[Milestone index](README.md) · [Roadmap](../README.md) · [Coverage contract](../../coverage/README.md) · [Repository scope](../../sources/repository.md)

Conditional Hoeffding control leading to bounded-increment Azuma-Hoeffding, maximal and two-sided forms, coordinate-reveal Doob martingales, and McDiarmid concentration.

## Legacy cluster metadata

- Cluster kind: `theorem`
- Legacy tier: `1`

## Provisional members

- Conditional Hoeffding MGF bound
- Bounded-increment Azuma-Hoeffding inequality
- Two-sided Azuma-Hoeffding inequality
- Maximal Azuma-Hoeffding inequality
- Natural coordinate-reveal filtration
- Coordinate-reveal Doob martingale
- McDiarmid bounded-difference inequality

## Prerequisite milestones

- [Martingales and conditional expectation](martingales-and-conditional-expectation.md)
- [Product probability and independence](product-probability-and-independence.md)
- [Scalar concentration inequalities](scalar-concentration-inequalities.md)

## Mathlib mapping

- Status: `partial`
- Primary file: `Mathlib/Probability/Moments/SubGaussian.lean`

### Declarations

- `ProbabilityTheory.HasCondSubgaussianMGF`
- `ProbabilityTheory.HasSubgaussianMGF.sum_of_hasCondSubgaussianMGF`
- `ProbabilityTheory.measure_sum_ge_le_of_hasCondSubgaussianMGF`
- `MeasureTheory.martingale_condExp`
- `MeasureTheory.maximal_ineq`

### Notes

Mathlib contains conditional expectation, filtrations, martingales, maximal inequalities, and conditional sub-Gaussian machinery, but not the full bounded-increment and bounded-difference assembly.

## Source references

- `ROADMAP.md` — Wave 2: martingale and bounded-difference branch
- `COVERAGE.md` — Product Spaces and Martingales: Azuma-Hoeffding and McDiarmid rows
- `Mathlib/Probability/Moments/SubGaussian.lean` — conditional sub-Gaussian machinery
