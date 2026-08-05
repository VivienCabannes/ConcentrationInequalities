---
kind: node
declaration: def
statement: formalized
lean: ProbabilityTheory.binomialKLChernoffBound
---

# Endpoint-complete binomial binary-KL Chernoff bound

For `n : ℕ` and Bernoulli parameters `q,p ∈ [0,1]`, define

\[
  B_n(q,p)=\exp\{-nD(\operatorname{Ber}(q)\|\operatorname{Ber}(p))\}
  \quad\text{in }\mathbb R_{\geq0}\cup\{\infty\}.
\]

The definition uses the extended-real exponential, so it is meaningful at all
endpoint parameters and evaluates naturally when the divergence is
infinite. This is `ProbabilityTheory.binomialKLChernoffBound` in
`Concentration/Scalar/BinomialKLChernoff.lean`; that module also proves its
zero-trial value and its finite-interior real-exponential formula.

## Depends on

- [Bernoulli binary relative entropy](bernoulli-kl-divergence.md)

## Proof depends on

None: this node introduces a definition.

## Sources and planning

- [Repository source map](../../sources/repository.md)
- [Roadmap](../README.md)
- [Coverage contract](../../coverage/README.md)
