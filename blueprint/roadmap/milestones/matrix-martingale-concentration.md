---
kind: roadmap
status: mapped
---

# Matrix martingale concentration

[Milestone index](README.md) · [Roadmap](../README.md) · [Coverage contract](../../coverage/README.md) · [Repository scope](../../sources/repository.md)

Trace-MGF concentration for adapted Hermitian matrix difference sequences, including matrix Azuma and variance-sensitive matrix Freedman inequalities.

## Legacy cluster metadata

- Cluster kind: `theorem`
- Legacy tier: `1`

## Provisional members

- Conditional matrix MGF bound
- Matrix exponential supermartingale
- Matrix Azuma inequality
- Predictable matrix quadratic variation
- Matrix Freedman inequality
- Two-sided spectral-norm matrix martingale corollary

## Prerequisite milestones

- [Trace-MGF matrix concentration](trace-mgf-matrix-concentration.md)
- [Martingales and conditional expectation](martingales-and-conditional-expectation.md)

## Mathlib mapping

- Status: `partial`
- Primary file: `Mathlib/Probability/Martingale/Basic.lean`

### Declarations

- `MeasureTheory.Martingale`
- `MeasureTheory.Supermartingale`
- `MeasureTheory.condExp`
- `Matrix.trace`
- `Matrix.IsHermitian.spectral_theorem`

### Notes

Scalar martingale/conditional-expectation and finite Hermitian matrix infrastructure exist. Conditional trace-MGF processes and matrix Azuma/Freedman inequalities are absent.

## Source references

- `ROADMAP.md` — Wave 5: matrix Azuma and Freedman
- `COVERAGE.md` — Matrix Concentration: Matrix Azuma/Freedman row
