---
kind: node
declaration: theorem
statement: formalized
proof: formalized
lean: ProbabilityTheory.measure_map_cast_binomial_sub_mean_ge_le_exp_neg_sq_div_two_mul_add, ProbabilityTheory.HasLaw.measure_sub_mean_ge_le_exp_neg_sq_div_two_mul_add_map_cast_binomial
---

# Upper additive binomial Chernoff bound

If `S` has binomial law `Bin(n,p)`, `mu = n p`, and `a >= 0`, then

\[
  \Pr\{S - \mu \geq a\}
    \leq \exp\!\left\{-\frac{a^2}{2\mu+a}\right\}.
\]

This is
`ProbabilityTheory.measure_map_cast_binomial_sub_mean_ge_le_exp_neg_sq_div_two_mul_add`.
The corresponding `HasLaw` declaration applies on an arbitrary sample space.

## Depends on

None represented in this blueprint slice.

## Proof depends on

- [Upper multiplicative binomial Chernoff bound](binomial-chernoff-multiplicative-upper.md)
- [Binomial moment-generating function](binomial-mgf.md)
- [Upper-tail MGF Chernoff bound](../foundations/upper-tail-mgf-chernoff-bound.md)

## Sources and planning

- [Repository source map](../../sources/repository.md)
- [Roadmap](../README.md)
- [Coverage contract](../../coverage/README.md)
