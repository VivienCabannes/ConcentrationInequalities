---
kind: roadmap
status: mapped
---

# Finite sampling and permutation foundations

[Milestone index](README.md) · [Roadmap](../README.md) · [Coverage contract](../../coverage/README.md) · [Repository scope](../../sources/repository.md)

Mathlib's uniform finite probability mass functions, uniform finite-set measures, and finite permutation combinatorics used to model sampling schemes.

## Legacy cluster metadata

- Cluster kind: `definition`
- Legacy tier: `1`

## Provisional members

- Uniform PMF on a nonempty Finset
- Uniform PMF on a nonempty finite type
- Uniform probability measure on a finite set
- Finite permutations and equivalences

## Prerequisite milestones

No coarse prerequisite milestone was recorded in the legacy graph.

## Mathlib mapping

- Status: `in-mathlib`
- Primary file: `Mathlib/Probability/Distributions/Uniform.lean`

### Declarations

- `PMF.uniformOfFinset`
- `PMF.uniformOfFintype`
- `ProbabilityTheory.uniformOn`
- `Equiv.Perm`

### Notes

Uniform finite PMFs and measures and permutation types are available. Mathlib does not provide the assembled without-replacement sampling law or its concentration theorems.

## Source references

- `COVERAGE.md` — Sampling and Empirical Processes: sampling and hypergeometric rows
- `Mathlib/Probability/Distributions/Uniform.lean` — uniformOfFinset and uniformOfFintype
- `Mathlib/Probability/UniformOn.lean` — uniform finite-set measure
