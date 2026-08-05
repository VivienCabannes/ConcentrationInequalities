---
kind: roadmap
status: mapped
---

# Finite-dimensional metric and spectral geometry

[Milestone index](README.md) · [Roadmap](../README.md) · [Coverage contract](../../coverage/README.md) · [Repository scope](../../sources/repository.md)

Mathlib's finite-dimensional compactness, Euclidean volume, finite-cover, operator-norm, Rayleigh-quotient, and Hermitian spectral infrastructure.

## Legacy cluster metadata

- Cluster kind: `theorem`
- Legacy tier: `1`

## Provisional members

- Compactness of finite-dimensional spheres
- Finite covers of compact metric sets
- Euclidean volume of finite-dimensional balls
- Operator norm from unit-sphere evaluations
- Rayleigh quotient norm formula
- Hermitian matrix to self-adjoint operator bridge
- Reality of Hermitian quadratic forms

## Prerequisite milestones

No coarse prerequisite milestone was recorded in the legacy graph.

## Mathlib mapping

- Status: `in-mathlib`
- Primary file: `Mathlib/Analysis/InnerProductSpace/Rayleigh.lean`

### Declarations

- `FiniteDimensional.proper`
- `isCompact_sphere`
- `Metric.exists_finite_isCover_of_isCompact`
- `EuclideanSpace.volume_ball`
- `InnerProductSpace.volume_ball`
- `ContinuousLinearMap.norm_eq_iSup_rayleighQuotient`
- `Matrix.isSymmetric_toEuclideanLin_iff`
- `Matrix.l2_opNorm_toEuclideanCLM`
- `Matrix.IsHermitian.im_star_dotProduct_mulVec_self`

### Notes

Compactness, Euclidean ball-volume formulas, RCLike Hermitian/symmetric bridges, quadratic-form reality, and spectral ingredients exist; the quantitative epsilon-net assembly remains in the dependent metric-entropy cluster.

## Source references

- `ROADMAP.md` — Reused Mathlib Foundation and Waves 2, 4, and 5
- `COVERAGE.md` — Vectors, covariance, and matrix prerequisites
- `Mathlib/Analysis/InnerProductSpace/Rayleigh.lean` — operator norm and Rayleigh quotients
- `Mathlib/Analysis/Matrix/Hermitian.lean` — Hermitian and symmetric bridges
