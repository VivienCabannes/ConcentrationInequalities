---
kind: node
declaration: theorem
statement: formalized
proof: formalized
lean: ProbabilityTheory.mgf_id_map_cast_binomial, ProbabilityTheory.mgf_id_map_cast_binomial_le_exp
---

# Binomial moment-generating function

For `S` with real-valued binomial law `Bin(n,p)`,

\[
  \operatorname{mgf}_S(t) = (1 + p(\exp(t) - 1))^n
  \leq \exp\!\left(np(\exp(t) - 1)\right).
\]

These are `ProbabilityTheory.mgf_id_map_cast_binomial` and
`ProbabilityTheory.mgf_id_map_cast_binomial_le_exp`, valid for every real
tilt.

## Depends on

- [Moment-generating function](../foundations/moment-generating-function.md)

## Proof depends on

None represented in this blueprint slice: the proof evaluates the binomial
integral directly and applies `1 + x ≤ exp x`.

## Sources and planning

- [Repository source map](../../sources/repository.md)
- [Roadmap](../README.md)
- [Coverage contract](../../coverage/README.md)
