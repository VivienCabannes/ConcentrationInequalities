---
kind: roadmap
status: mapped
---

# Hermitian matrix Bernstein concentration

[Milestone index](README.md) · [Roadmap](../README.md) · [Coverage contract](../../coverage/README.md) · [Repository scope](../../sources/repository.md)

Dimension-dependent finite-net Bernstein bounds for sums of independent Hermitian matrices through scalar quadratic forms and spectral-norm recovery, distinct from sharp trace-MGF Bernstein.

## Legacy cluster metadata

- Cluster kind: `theorem`
- Legacy tier: `1`

## Provisional members

- Hermitian quadratic-form variance comparison
- Fixed-direction matrix Bernstein bound
- Hermitian spectral norm recovery from a net
- Matrix Bernstein inequality via a net
- Two-sided matrix spectral-norm Bernstein corollary

## Prerequisite milestones

- [Finite-dimensional metric and spectral geometry](finite-dimensional-metric-and-spectral-geometry.md)
- [Metric entropy and finite nets](metric-entropy-and-finite-nets.md)
- [Scalar Bernstein concentration](scalar-bernstein-concentration.md)
- [Product probability and independence](product-probability-and-independence.md)

## Mathlib mapping

- Status: `partial`
- Primary file: `Mathlib/Analysis/Matrix/Spectrum.lean`

### Declarations

- `Matrix.IsHermitian`
- `Matrix.IsHermitian.spectral_theorem`
- `ContinuousLinearMap.norm_eq_iSup_rayleighQuotient`
- `ProbabilityTheory.iIndepFun.comp`

### Notes

Hermitian spectra, Rayleigh quotients, independence transport, and scalar Bernstein prerequisites exist. The quadratic-form variance comparison and finite-net matrix assembly are missing; this branch does not provide sharp trace-MGF constants.

## Source references

- `ROADMAP.md` — Wave 5: finite-net matrix Bernstein
- `COVERAGE.md` — Matrix Concentration: net-based matrix Bernstein row
- `Mathlib/Analysis/Matrix/Spectrum.lean` — Hermitian spectral API
