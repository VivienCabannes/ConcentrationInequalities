---
kind: roadmap
status: mapped
---

# Hermitian matrix concentration

[Milestone index](README.md) · [Roadmap](../README.md) · [Coverage contract](../../coverage/README.md) · [Repository scope](../../sources/repository.md)

Dimension-dependent finite-net Hoeffding bounds for sums of bounded independent Hermitian matrices, kept distinct from the later sharp trace-MGF matrix family.

## Legacy cluster metadata

- Cluster kind: `theorem`
- Legacy tier: `1`

## Provisional members

- Hermitian quadratic-form reality and interval control
- Fixed-direction matrix Hoeffding bound
- Hermitian spectral norm recovery from a net
- Matrix Hoeffding inequality via a net
- Justified extremal-eigenvalue tails from a spectral-norm bound

## Prerequisite milestones

- [Finite-dimensional metric and spectral geometry](finite-dimensional-metric-and-spectral-geometry.md)
- [Metric entropy and finite nets](metric-entropy-and-finite-nets.md)
- [Scalar concentration inequalities](scalar-concentration-inequalities.md)

## Mathlib mapping

- Status: `partial`
- Primary file: `Mathlib/Analysis/Matrix/Spectrum.lean`

### Declarations

- `Matrix.IsHermitian`
- `Matrix.isSymmetric_toEuclideanLin_iff`
- `Matrix.toEuclideanCLM`
- `Matrix.IsHermitian.eigenvalues`
- `Matrix.IsHermitian.spectral_theorem`
- `Matrix.PosSemidef.eigenvalues_nonneg`
- `ContinuousLinearMap.norm_eq_iSup_rayleighQuotient`
- `ProbabilityTheory.hasSubgaussianMGF_of_mem_Icc`

### Notes

Spectral, Rayleigh-quotient, and bounded scalar quadratic-form infrastructure exists. The fixed-direction and finite-net probability assembly is missing; it is an intermediate dimension-dependent result, not a substitute for sharp trace-MGF matrix Hoeffding.

## Source references

- `ROADMAP.md` — Wave 5: finite-net Hermitian matrix Hoeffding
- `COVERAGE.md` — Matrix Concentration: net-based matrix Hoeffding row
- `Mathlib/Analysis/Matrix/Spectrum.lean` — Hermitian spectrum API
