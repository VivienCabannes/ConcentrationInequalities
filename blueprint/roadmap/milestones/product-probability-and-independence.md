---
kind: roadmap
status: mapped
---

# Product probability and independence

[Milestone index](README.md) · [Roadmap](../README.md) · [Coverage contract](../../coverage/README.md) · [Repository scope](../../sources/repository.md)

Mathlib's product measures, probability kernels, independent families, and measurable composition infrastructure for independent resampling and product-space arguments.

## Legacy cluster metadata

- Cluster kind: `definition`
- Legacy tier: `1`

## Provisional members

- Binary and finite product measures
- Measure-kernel composition product
- Independent functions and sets
- Measurable transport of independent functions
- Conditional distributions on product spaces

## Prerequisite milestones

No coarse prerequisite milestone was recorded in the legacy graph.

## Mathlib mapping

- Status: `in-mathlib`
- Primary file: `Mathlib/Probability/Independence/Basic.lean`

### Declarations

- `ProbabilityTheory.iIndepFun`
- `ProbabilityTheory.IndepFun`
- `ProbabilityTheory.iIndepFun.comp`
- `MeasureTheory.Measure.compProd`
- `ProbabilityTheory.condDistrib`

### Notes

Definitions of independent families and their closure API, product measures, composition-product kernels, and conditional distributions are present. Concentration-specific replacement couplings remain in dependent clusters.

## Source references

- `ROADMAP.md` — Waves 1-2: independent sums, resampling, and product spaces
- `Mathlib/Probability/Independence/Basic.lean` — independent function definitions and closure
- `Mathlib/Probability/Kernel/Composition/MeasureCompProd.lean` — composition-product kernels
