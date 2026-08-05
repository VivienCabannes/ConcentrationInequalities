---
kind: roadmap
status: mapped
---

# Martingales and conditional expectation

[Milestone index](README.md) · [Roadmap](../README.md) · [Coverage contract](../../coverage/README.md) · [Repository scope](../../sources/repository.md)

Mathlib's conditional expectation, filtrations, martingales and supermartingales, predictable decompositions, stopping times, optional stopping, and generic maximal inequalities.

## Legacy cluster metadata

- Cluster kind: `theorem`
- Legacy tier: `1`

## Provisional members

- Conditional expectation and tower property
- Natural filtration and adapted processes
- Martingale from conditionally centered increments
- Doob martingale and decomposition
- Supermartingales and stopping times
- Stopped processes and optional stopping
- Doob weak maximal inequality

## Prerequisite milestones

- [Product probability and independence](product-probability-and-independence.md)

## Mathlib mapping

- Status: `in-mathlib`
- Primary file: `Mathlib/Probability/Martingale/Basic.lean`

### Declarations

- `MeasureTheory.condExp`
- `MeasureTheory.Filtration.natural`
- `MeasureTheory.Martingale`
- `MeasureTheory.Supermartingale`
- `MeasureTheory.martingale_condExp`
- `MeasureTheory.martingale_of_condExp_sub_eq_zero_nat`
- `MeasureTheory.martingalePart_add_predictablePart`
- `MeasureTheory.martingale_martingalePart`
- `MeasureTheory.IsStoppingTime`
- `MeasureTheory.stoppedProcess`
- `MeasureTheory.submartingale_iff_expected_stoppedValue_mono`
- `MeasureTheory.maximal_ineq`

### Notes

The measure-theoretic martingale foundation is present; concentration-specific exponential-process assemblies remain in the dependent cluster.

## Source references

- `ROADMAP.md` — Reused Mathlib Foundation and Waves 2 and 6
- `COVERAGE.md` — Product Spaces and Martingales prerequisites
- `Mathlib/Probability/Martingale/Basic.lean` — martingale definitions and constructors
- `Mathlib/Probability/Martingale/OptionalStopping.lean` — stopping and maximal infrastructure
