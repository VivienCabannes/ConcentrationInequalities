---
kind: roadmap
status: mapped
---

# Elementary probability and moment inequalities

[Milestone index](README.md) · [Roadmap](../README.md) · [Coverage contract](../../coverage/README.md) · [Repository scope](../../sources/repository.md)

Mathlib's Markov and Chebyshev inequalities, real-measure union bounds, and Borel-Cantelli lemmas used as elementary concentration foundations.

## Legacy cluster metadata

- Cluster kind: `theorem`
- Legacy tier: `1`

## Provisional members

- Nonnegative Markov inequality
- Absolute-moment Markov inequality
- Chebyshev variance inequality
- Finite and countable union bounds
- First Borel-Cantelli lemma
- Second Borel-Cantelli lemma

## Prerequisite milestones

No coarse prerequisite milestone was recorded in the legacy graph.

## Mathlib mapping

- Status: `in-mathlib`
- Primary file: `Mathlib/Probability/Moments/Variance.lean`

### Declarations

- `MeasureTheory.mul_meas_ge_le_lintegral`
- `MeasureTheory.meas_ge_le_lintegral_div`
- `ProbabilityTheory.meas_ge_le_variance_div_sq`
- `MeasureTheory.measureReal_biUnion_finset_le`
- `MeasureTheory.measure_limsup_atTop_eq_zero`
- `ProbabilityTheory.measure_limsup_eq_one`

### Notes

Mathlib directly supplies Markov and variance-form Chebyshev bounds, finite real-measure union bounds, and both standard Borel-Cantelli directions across the listed probability and measure files.

## Source references

- `COVERAGE.md` — Foundations and Scalar Bounds: Markov, Chebyshev, union, and Borel-Cantelli rows
- `Mathlib/Probability/Moments/Variance.lean` — Chebyshev inequalities
- `Mathlib/Probability/BorelCantelli.lean` — second Borel-Cantelli lemma
