---
kind: roadmap
status: mapped
---

# Sampling without replacement concentration

[Milestone index](README.md) · [Roadmap](../README.md) · [Coverage contract](../../coverage/README.md) · [Repository scope](../../sources/repository.md)

Concentration for finite-population samples drawn without replacement, including Hoeffding comparison, Serfling finite-population correction, and hypergeometric tails.

## Legacy cluster metadata

- Cluster kind: `theorem`
- Legacy tier: `1`

## Provisional members

- Ordered sample without replacement
- Exchangeability and negative-dependence facts
- Hoeffding convex-order comparison
- Without-replacement Hoeffding inequality
- Serfling inequality
- Hypergeometric additive tail bound
- Hypergeometric multiplicative tail bound

## Prerequisite milestones

- [Finite sampling and permutation foundations](finite-sampling-and-permutation-foundations.md)
- [Scalar concentration inequalities](scalar-concentration-inequalities.md)
- [Classical scalar variance and Chernoff refinements](classical-scalar-variance-and-chernoff-refinements.md)

## Mathlib mapping

- Status: `partial`
- Primary file: `Mathlib/Probability/Distributions/Uniform.lean`

### Declarations

- `PMF.uniformOfFinset`
- `PMF.uniformOfFintype`
- `ProbabilityTheory.uniformOn`
- `Equiv.Perm`

### Notes

Uniform finite sampling and permutation combinatorics exist, but no without-replacement sampling model, Hoeffding comparison, Serfling correction, or hypergeometric concentration API was found.

## Source references

- `ROADMAP.md` — Wave 3: finite-population bounds
- `COVERAGE.md` — Sampling and Empirical Processes: sampling without replacement and hypergeometric rows
