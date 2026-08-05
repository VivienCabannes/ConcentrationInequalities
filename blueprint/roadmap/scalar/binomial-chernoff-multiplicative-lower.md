---
kind: node
declaration: theorem
statement: formalized
proof: formalized
lean: ProbabilityTheory.measure_map_cast_binomial_le_le_exp_neg_mul_klFun, ProbabilityTheory.measure_map_cast_binomial_le_le_exp_neg_mul_sq_div_two, ProbabilityTheory.HasLaw.measure_le_le_exp_neg_mul_klFun_map_cast_binomial, ProbabilityTheory.HasLaw.measure_le_le_exp_neg_mul_sq_div_two_map_cast_binomial
---

# Lower multiplicative binomial Chernoff bound

If `S` has binomial law `Bin(n,p)`, `mu = n p`, and `0 <= delta <= 1`, then

\[
  \Pr\{S \leq (1-\delta)\mu\}
    \leq \exp\{-\mu\,\operatorname{klFun}(1-\delta)\}
    \leq \exp\!\left\{-\frac{\mu\delta^2}{2}\right\}.
\]

Here `klFun(1-delta) = (1-delta) log(1-delta) + delta`. The endpoint
`delta = 1` is included through the exact zero-count probability, rather than
by treating `log 0` as a finite Chernoff tilt.

## Depends on

None represented in this blueprint slice.

## Proof depends on

- [Binomial moment-generating function](binomial-mgf.md)
- [Lower-tail MGF Chernoff bound](../foundations/lower-tail-mgf-chernoff-bound.md)

## Sources and planning

- [Repository source map](../../sources/repository.md)
- [Roadmap](../README.md)
- [Coverage contract](../../coverage/README.md)
