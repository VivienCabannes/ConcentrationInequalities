---
kind: roadmap
status: mapped
---

# Sequential and self-normalized concentration

[Milestone index](README.md) · [Roadmap](../README.md) · [Coverage contract](../../coverage/README.md) · [Repository scope](../../sources/repository.md)

Time-uniform and self-normalized martingale concentration via nonnegative supermartingales, Ville's inequality, mixture boundaries, and predictable normalizers.

## Legacy cluster metadata

- Cluster kind: `theorem`
- Legacy tier: `1`

## Provisional members

- Ville maximal inequality for nonnegative supermartingales
- Method-of-mixtures boundary
- Stitched time-uniform boundary
- Scalar confidence sequence
- Self-normalized exponential supermartingale
- Canonical de la Pena self-normalized inequality
- Empirical-Bernstein confidence sequence

## Prerequisite milestones

- [Martingales and conditional expectation](martingales-and-conditional-expectation.md)
- [Variance-sensitive martingale concentration](variance-sensitive-martingale-concentration.md)
- [Information divergence and exponential tilting](information-divergence-and-exponential-tilting.md)

## Mathlib mapping

- Status: `partial`
- Primary file: `Mathlib/Probability/Martingale/OptionalStopping.lean`

### Declarations

- `MeasureTheory.Supermartingale`
- `MeasureTheory.IsStoppingTime`
- `MeasureTheory.stoppedProcess`
- `MeasureTheory.maximal_ineq`

### Notes

Supermartingales, stopping times, stopped processes, and generic maximal inequalities exist. Ville, mixture/stitching, confidence-sequence, and self-normalized concentration statements are not assembled.

## Source references

- `ROADMAP.md` — Wave 6: Sequential, Dependent, and Process-Level Representatives
- `COVERAGE.md` — Product Spaces and Martingales: self-normalized and time-uniform rows
