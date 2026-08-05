---
kind: node
declaration: def
statement: formalized
lean: InformationTheory.bernoulliKLReal, InformationTheory.bernoulliKL
---

# Bernoulli binary relative entropy

For parameters `q,p ∈ [0,1]`, `bernoulliKLReal q p` is the finite real
formula

\[
  p\,\operatorname{klFun}(q/p)
  +(1-p)\,\operatorname{klFun}((1-q)/(1-p)).
\]

When `0 < p < 1`, this equals the usual binary relative entropy

\[
  q\log(q/p)+(1-q)\log((1-q)/(1-p)).
\]

The endpoint-complete definition `bernoulliKL q p : ℝ≥0∞` agrees with the
real formula in the interior, is zero when the two endpoint laws agree, and is
infinite when the reference Bernoulli law assigns zero mass to an outcome
which the target law assigns positive mass. Both definitions and their
endpoint and nonnegativity lemmas are in
`Concentration/Scalar/BernoulliKL.lean`.

## Depends on

None represented in this blueprint slice.

## Proof depends on

None: this node introduces definitions.

## Sources and planning

- [Repository source map](../../sources/repository.md)
- [Roadmap](../README.md)
- [Coverage contract](../../coverage/README.md)
