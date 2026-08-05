---
kind: roadmap
status: mapped
---

# Tail integration and special functions

[Milestone index](README.md) · [Roadmap](../README.md) · [Coverage contract](../../coverage/README.md) · [Repository scope](../../sources/repository.md)

Mathlib's layer-cake formulas, real-power tail integrals, and Gamma-function identities used to convert concentration tails into moment and expectation bounds.

## Legacy cluster metadata

- Cluster kind: `theorem`
- Legacy tier: `1`

## Provisional members

- Layer-cake representation by strict tail measures
- Layer-cake representation by weak tail measures
- Expected nonnegative variable from its tail
- Gamma integral for powers times an exponential
- Gamma values at natural numbers

## Prerequisite milestones

No coarse prerequisite milestone was recorded in the legacy graph.

## Mathlib mapping

- Status: `in-mathlib`
- Primary file: `Mathlib/MeasureTheory/Integral/Layercake.lean`

### Declarations

- `MeasureTheory.lintegral_comp_eq_lintegral_meas_lt_mul`
- `MeasureTheory.lintegral_eq_lintegral_meas_lt`
- `MeasureTheory.Integrable.integral_eq_integral_meas_lt`
- `Real.integral_rpow_mul_exp_neg_mul_Ioi`
- `Real.Gamma_nat_eq_factorial`

### Notes

Mathlib directly supplies the tail-integral identities and Gamma integrals needed for quantitative moment calculations.

## Source references

- `ROADMAP.md` — Reused Mathlib Foundation and vector/process expectation dependencies
- `COVERAGE.md` — Tail-class, vector expectation, and chaining prerequisites
- `Mathlib/MeasureTheory/Integral/Layercake.lean` — layer-cake and tail probability formulas
- `Mathlib/Analysis/SpecialFunctions/Gamma/Basic.lean` — Gamma integrals and natural values
