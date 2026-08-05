---
kind: roadmap
status: mapped
---

# Scalar Bernstein concentration

[Milestone index](README.md) · [Roadmap](../README.md) · [Coverage contract](../../coverage/README.md) · [Repository scope](../../sources/repository.md)

Scalar Bennett, Bernstein, and empirical-Bernstein concentration obtained from the reusable sub-gamma/sub-exponential calculus for bounded or locally MGF-controlled independent variables.

## Legacy cluster metadata

- Cluster kind: `theorem`
- Legacy tier: `1`

## Provisional members

- Bounded centered variable Bennett MGF bound
- Bennett tail inequality for independent bounded sums
- Bernstein relaxation of Bennett's bound
- Weighted Bernstein inequality
- Empirical-mean Bernstein inequality
- Observable-variance empirical Bernstein inequality

## Prerequisite milestones

- [Elementary probability and moment inequalities](elementary-probability-and-moment-inequalities.md)
- [Moment-generating functions and Chernoff bounds](moment-generating-functions-and-chernoff-bounds.md)
- [Product probability and independence](product-probability-and-independence.md)

## Mathlib mapping

- Status: `partial`
- Primary file: Not recorded in the legacy graph.

### Declarations

- `ProbabilityTheory.mgf`
- `ProbabilityTheory.cgf`
- `ProbabilityTheory.measure_ge_le_exp_mul_mgf`
- `ProbabilityTheory.iIndepFun.mgf_sum`
- `ProbabilityTheory.hasSubgaussianMGF_of_mem_Icc`

### Notes

Generic MGF/CGF Chernoff, independence, and bounded-variable sub-Gaussian infrastructure exist. Mathlib has no assembled scalar Bennett, Bernstein, sub-exponential-sum, or empirical-Bernstein concentration API.

## Source references

- `ROADMAP.md` — Wave 1: Light-Tailed Scalar Calculus
- `COVERAGE.md` — Foundations and Scalar Bounds: Bennett, Bernstein, and empirical Bernstein rows
- `Mathlib/Probability/Moments/Basic.lean` — MGF and Chernoff infrastructure
