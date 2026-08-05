---
kind: roadmap
status: mapped
---

# Matrix exponential, trace, and Hermitian functional calculus

[Milestone index](README.md) · [Roadmap](../README.md) · [Coverage contract](../../coverage/README.md) · [Repository scope](../../sources/repository.md)

Mathlib's finite matrix trace, matrix exponential, Hermitian spectral theorem, and continuous functional calculus needed for trace-MGF arguments.

## Legacy cluster metadata

- Cluster kind: `definition`
- Legacy tier: `1`

## Provisional members

- Finite matrix trace and cyclicity
- Matrix exponential and conjugate transpose
- Exponential of commuting matrix sums
- Hermitian spectral theorem
- Hermitian continuous functional calculus
- Characteristic polynomial of a Hermitian spectral function

## Prerequisite milestones

- [Finite-dimensional metric and spectral geometry](finite-dimensional-metric-and-spectral-geometry.md)

## Mathlib mapping

- Status: `in-mathlib`
- Primary file: `Mathlib/Analysis/Normed/Algebra/MatrixExponential.lean`

### Declarations

- `Matrix.trace`
- `Matrix.trace_mul_comm`
- `Matrix.exp_conjTranspose`
- `Matrix.exp_add_of_commute`
- `Matrix.IsHermitian.spectral_theorem`
- `Matrix.IsHermitian.cfc`

### Notes

Trace, matrix exponential, Hermitian spectra, and continuous functional calculus exist. Golden-Thompson/Lieb-type trace inequalities and matrix Laplace-transform concentration are absent.

## Source references

- `ROADMAP.md` — Wave 5: trace-MGF matrix infrastructure
- `COVERAGE.md` — Matrix Concentration: sharp trace-MGF rows
- `Mathlib/Analysis/Normed/Algebra/MatrixExponential.lean` — matrix exponential API
- `Mathlib/Analysis/Matrix/HermitianFunctionalCalculus.lean` — Hermitian continuous functional calculus
