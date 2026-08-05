---
kind: node
declaration: theorem
---

# Exact binomial binary-KL tail bound

Let `S` have the real-valued binomial law `Bin(n,p)`. The planned
endpoint-complete theorem gives both monotone tails: for `p ≤ q`,

\[
  \Pr\{nq\leq S\}\leq B_n(q,p),
\]

and for `q ≤ p`,

\[
  \Pr\{S\leq nq\}\leq B_n(q,p).
\]

Thus the exponent is the exact binary relative entropy, rather than the
one-parameter Bennett rate `klFun` used by the completed multiplicative
binomial bounds.

For interior parameters, the proof should apply the fixed-tilt Chernoff bound
and the exact binomial MGF at the log-odds tilt
`log (q(1-p)/(p(1-q)))`, then identify the optimized exponent with binary KL.
The endpoint cases should use the binomial support and the exact zero-count or
all-success probabilities; the private support lemmas already staged in
`Concentration/Scalar/BinomialKLChernoff.lean` are evidence for this split.

## Depends on

- [Endpoint-complete binomial binary-KL Chernoff bound](binomial-kl-chernoff-bound.md)

## Proof depends on

- [Binomial moment-generating function](binomial-mgf.md)
- [Upper-tail MGF Chernoff bound](../foundations/upper-tail-mgf-chernoff-bound.md)
- [Lower-tail MGF Chernoff bound](../foundations/lower-tail-mgf-chernoff-bound.md)

## Sources and planning

- [Repository source map](../../sources/repository.md)
- [Roadmap](../README.md)
- [Coverage contract](../../coverage/README.md)
