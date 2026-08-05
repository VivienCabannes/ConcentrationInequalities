---
kind: roadmap
status: mapped
---

# Rectangular and intrinsic-dimension matrix concentration

[Milestone index](README.md) · [Roadmap](../README.md) · [Coverage contract](../../coverage/README.md) · [Repository scope](../../sources/repository.md)

Rectangular matrix concentration through self-adjoint dilation and effective-rank or intrinsic-dimension refinements of base trace-MGF inequalities.

## Legacy cluster metadata

- Cluster kind: `theorem`
- Legacy tier: `1`

## Provisional members

- Self-adjoint dilation of a rectangular matrix
- Dilation norm identity
- Rectangular matrix Chernoff inequality
- Rectangular matrix Hoeffding inequality
- Rectangular matrix Bennett inequality
- Rectangular matrix Bernstein inequality
- Rectangular matrix Azuma inequality
- Rectangular matrix Freedman inequality
- Intrinsic-dimension Laplace-transform bound
- Effective-rank matrix Bernstein inequality

## Prerequisite milestones

- [Trace-MGF matrix concentration](trace-mgf-matrix-concentration.md)
- [Matrix martingale concentration](matrix-martingale-concentration.md)
- [Finite-dimensional metric and spectral geometry](finite-dimensional-metric-and-spectral-geometry.md)

## Mathlib mapping

- Status: `partial`
- Primary file: `Mathlib/Analysis/Matrix/Spectrum.lean`

### Declarations

- `Matrix.fromBlocks`
- `Matrix.IsHermitian.spectral_theorem`
- `Matrix.l2_opNorm_toEuclideanCLM`
- `ContinuousLinearMap.norm_eq_iSup_rayleighQuotient`

### Notes

Block matrices, operator norms, and Hermitian spectral theory exist. A reusable self-adjoint dilation concentration interface and intrinsic-dimension refinements are absent.

## Source references

- `ROADMAP.md` — Wave 5: rectangular and intrinsic-dimension variants
- `COVERAGE.md` — Matrix Concentration: rectangular dilation and intrinsic dimension rows
