---
kind: roadmap
status: mapped
---

# Metric entropy and finite nets

[Milestone index](README.md) · [Roadmap](../README.md) · [Coverage contract](../../coverage/README.md) · [Repository scope](../../sources/repository.md)

Finite covers, covering numbers, explicit Euclidean sphere nets, and quantitative recovery of vector and Hermitian operator norms from finite evaluations.

## Legacy cluster metadata

- Cluster kind: `theorem`
- Legacy tier: `1`

## Provisional members

- Finite cover of a compact metric set
- Finite net represented as a Finset
- Volumetric Euclidean ball covering estimate
- Euclidean sphere net cardinality bound
- Linear functional norm recovery from a net
- Hermitian spectral norm recovery from quadratic forms on a net

## Prerequisite milestones

- [Finite-dimensional metric and spectral geometry](finite-dimensional-metric-and-spectral-geometry.md)

## Mathlib mapping

- Status: `partial`
- Primary file: `Mathlib/Topology/MetricSpace/CoveringNumbers.lean`

### Declarations

- `Metric.IsCover`
- `Metric.exists_finite_isCover_of_isCompact`
- `Metric.coveringNumber`
- `Metric.minimalCover`
- `Metric.finite_minimalCover`
- `ContinuousLinearMap.norm_eq_iSup_rayleighQuotient`

### Notes

Generic covering-number and compactness APIs exist; explicit finite-dimensional cardinality and norm-recovery results are missing.

## Source references

- `ROADMAP.md` — Wave 2: metric-net branch
- `COVERAGE.md` — Vectors and Covariance: finite Euclidean nets row
- `Mathlib/Topology/MetricSpace/CoveringNumbers.lean` — covering and packing number API
