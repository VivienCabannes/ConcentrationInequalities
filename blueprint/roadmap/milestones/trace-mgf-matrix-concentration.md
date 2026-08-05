---
kind: roadmap
status: mapped
---

# Trace-MGF matrix concentration

[Milestone index](README.md) · [Roadmap](../README.md) · [Coverage contract](../../coverage/README.md) · [Repository scope](../../sources/repository.md)

Sharp finite-dimensional Hermitian matrix concentration through trace Laplace transforms, including independent-sum matrix Chernoff, Hoeffding, Bennett, and Bernstein inequalities.

## Legacy cluster metadata

- Cluster kind: `theorem`
- Legacy tier: `1`

## Provisional members

- Matrix Laplace-transform master tail bound
- Trace exponential monotonicity prerequisites
- Golden-Thompson trace inequality
- Lieb concavity or a usable trace-MGF substitute
- Independent-sum trace-MGF subadditivity
- Matrix Chernoff inequality
- Sharp matrix Hoeffding inequality
- Matrix Bennett inequality
- Matrix Bernstein inequality

## Prerequisite milestones

- [Matrix exponential, trace, and Hermitian functional calculus](matrix-exponential-trace-and-hermitian-functional-calculus.md)
- [Moment-generating functions and Chernoff bounds](moment-generating-functions-and-chernoff-bounds.md)
- [Product probability and independence](product-probability-and-independence.md)

## Mathlib mapping

- Status: `partial`
- Primary file: `Mathlib/Analysis/Normed/Algebra/MatrixExponential.lean`

### Declarations

- `Matrix.trace`
- `Matrix.exp_conjTranspose`
- `Matrix.IsHermitian.spectral_theorem`
- `Matrix.IsHermitian.cfc`
- `ProbabilityTheory.iIndepFun`

### Notes

Matrix exponential, trace, Hermitian spectra, functional calculus, and independence exist. Golden-Thompson/Lieb trace inequalities, trace-MGF subadditivity, and the sharp matrix concentration suite are absent.

## Source references

- `ROADMAP.md` — Wave 5: Finite-Dimensional Matrix Concentration
- `COVERAGE.md` — Matrix Concentration: matrix Chernoff through Bennett/Bernstein rows
