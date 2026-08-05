---
kind: roadmap
status: mapped
---

# Gaussian-process and chaining concentration

[Milestone index](README.md) · [Roadmap](../README.md) · [Coverage contract](../../coverage/README.md) · [Repository scope](../../sources/repository.md)

Canonical finite-dimensional Gaussian-process comparison and concentration results together with entropy and chaining bounds for suprema.

## Legacy cluster metadata

- Cluster kind: `theorem`
- Legacy tier: `1`

## Provisional members

- Canonical pseudometric of a Gaussian process
- Slepian comparison inequality
- Sudakov-Fernique comparison inequality
- Borell-TIS concentration inequality
- Dudley entropy integral
- Finite admissible chaining sequence
- Generic-chaining upper-bound representative

## Prerequisite milestones

- [Gaussian distributions and processes](gaussian-distributions-and-processes.md)
- [Gaussian and geometric concentration](gaussian-and-geometric-concentration.md)
- [Metric entropy and finite nets](metric-entropy-and-finite-nets.md)
- [Tail integration and special functions](tail-integration-and-special-functions.md)

## Mathlib mapping

- Status: `partial`
- Primary file: `Mathlib/Probability/Distributions/Gaussian/IsGaussianProcess/Def.lean`

### Declarations

- `ProbabilityTheory.IsGaussianProcess`
- `ProbabilityTheory.IsGaussian.exists_integrable_exp_sq`
- `Metric.coveringNumber`
- `Metric.finite_minimalCover`

### Notes

Gaussian-process predicates, Gaussian integrability, and covering numbers exist. Slepian/Sudakov-Fernique, Borell-TIS, Dudley, and generic-chaining concentration statements are absent.

## Source references

- `ROADMAP.md` — Wave 6: process-level representatives
- `COVERAGE.md` — Dependence, Processes, and Structured Statistics: Gaussian processes and chaining rows
