---
kind: roadmap
status: mapped
---

# Variance-sensitive martingale concentration

[Milestone index](README.md) · [Roadmap](../README.md) · [Coverage contract](../../coverage/README.md) · [Repository scope](../../sources/repository.md)

Conditional Bernstein control, predictable quadratic variation, stopped exponential supermartingales, and scalar Freedman concentration for bounded martingale differences.

## Legacy cluster metadata

- Cluster kind: `theorem`
- Legacy tier: `1`

## Provisional members

- Predictable conditional variance process
- Conditional Bennett or Bernstein MGF bound
- Stopped exponential supermartingale
- Freedman upper-tail inequality
- Two-sided Freedman inequality
- Maximal Freedman inequality

## Prerequisite milestones

- [Martingales and conditional expectation](martingales-and-conditional-expectation.md)
- [Scalar Bernstein concentration](scalar-bernstein-concentration.md)

## Mathlib mapping

- Status: `partial`
- Primary file: `Mathlib/Probability/Martingale/OptionalStopping.lean`

### Declarations

- `MeasureTheory.condExp`
- `MeasureTheory.Martingale`
- `MeasureTheory.Supermartingale`
- `MeasureTheory.IsStoppingTime`
- `MeasureTheory.stoppedProcess`
- `MeasureTheory.submartingale_iff_expected_stoppedValue_mono`
- `MeasureTheory.maximal_ineq`

### Notes

Conditional expectation, martingales, and stopping/maximal infrastructure exist, but the predictable-variance and exponential-supermartingale concentration assembly is missing.

## Source references

- `ROADMAP.md` — Wave 2: variance-sensitive martingale branch
- `COVERAGE.md` — Product Spaces and Martingales: Freedman row
- `Mathlib/Probability/Martingale/OptionalStopping.lean` — stopping and maximal infrastructure
