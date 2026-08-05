---
kind: node
declaration: theorem
statement: formalized
proof: formalized
lean: ProbabilityTheory.mgf_id_bernoulliMeasure, ProbabilityTheory.mgf_id_bernoulliMeasure_one_zero
---

# Bernoulli moment-generating function

For the Bernoulli law on `0` and `1` with success probability `p`,

\[
  \operatorname{mgf}(t) = 1 + p(\exp(t) - 1).
\]

This is `ProbabilityTheory.mgf_id_bernoulliMeasure_one_zero`. The more general
`mgf_id_bernoulliMeasure` evaluates a Bernoulli law supported on any two real
values.

## Depends on

- [Moment-generating function](../foundations/moment-generating-function.md)

## Proof depends on

None represented in this blueprint slice.

## Sources and planning

- [Repository source map](../../sources/repository.md)
- [Roadmap](../README.md)
- [Coverage contract](../../coverage/README.md)
