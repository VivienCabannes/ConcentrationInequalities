---
kind: node
declaration: theorem
statement: formalized
proof: formalized
lean: ProbabilityTheory.measure_map_cast_binomial_ge_le_exp_neg_mul_klFun, ProbabilityTheory.measure_map_cast_binomial_ge_le_exp_neg_mul_sq_div_two_add, ProbabilityTheory.HasLaw.measure_ge_le_exp_neg_mul_klFun_map_cast_binomial, ProbabilityTheory.HasLaw.measure_ge_le_exp_neg_mul_sq_div_two_add_map_cast_binomial
---

# Upper multiplicative binomial Chernoff bound

If `S` has binomial law `Bin(n,p)`, `mu = n p`, and `delta >= 0`, then

\[
  \Pr\{S \geq (1+\delta)\mu\}
    \leq \exp\{-\mu\,\operatorname{klFun}(1+\delta)\}
    \leq \exp\!\left\{-\frac{\mu\delta^2}{2+\delta}\right\}.
\]

Here `klFun(1+delta) = (1+delta) log(1+delta) - delta`. This is the upper
multiplicative form only; `klFun` is not the two-parameter binary Bernoulli
divergence.

## Depends on

None represented in this blueprint slice.

## Proof depends on

- [Binomial moment-generating function](binomial-mgf.md)
- [Upper-tail MGF Chernoff bound](../foundations/upper-tail-mgf-chernoff-bound.md)

## Sources and planning

- [Repository source map](../../sources/repository.md)
- [Roadmap](../README.md)
- [Coverage contract](../../coverage/README.md)
