---
kind: roadmap
status: mapped
---

# Moment-generating functions and Chernoff bounds

[Milestone index](README.md) · [Roadmap](../README.md) · [Coverage contract](../../coverage/README.md) · [Repository scope](../../sources/repository.md)

Mathlib's scalar MGF and CGF definitions, fixed-tilt exponential Markov-Chernoff inequalities, exponential tilting, and independent finite-sum factorization.

## Legacy cluster metadata

- Cluster kind: `theorem`
- Legacy tier: `1`

## Provisional members

- Moment-generating function and cumulant-generating function
- Upper- and lower-tail MGF Chernoff bounds
- Upper- and lower-tail CGF Chernoff bounds
- Binary independent-sum MGF and CGF identities
- Independent finite-sum MGF and CGF factorization

## Prerequisite milestones

- [Elementary probability and moment inequalities](elementary-probability-and-moment-inequalities.md)

## Mathlib mapping

- Status: `in-mathlib`
- Primary file: `Mathlib/Probability/Moments/Basic.lean`

### Declarations

- `ProbabilityTheory.mgf`
- `ProbabilityTheory.cgf`
- `ProbabilityTheory.measure_ge_le_exp_mul_mgf`
- `ProbabilityTheory.measure_le_le_exp_mul_mgf`
- `ProbabilityTheory.iIndepFun.mgf_sum`
- `ProbabilityTheory.iIndepFun.cgf_sum`

### Notes

The foundational definitions, Chernoff bounds, and independent-sum factorizations are present directly in Mathlib.

## Source references

- `ROADMAP.md` — Reused Mathlib Foundation and Wave 0
- `COVERAGE.md` — Foundations and Scalar Bounds: exponential Chernoff REUSE row
- `Mathlib/Probability/Moments/Basic.lean` — MGF, CGF, Chernoff, and independence declarations
