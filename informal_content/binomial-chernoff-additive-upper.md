# Upper additive binomial Chernoff bound

If `S` has binomial law `Bin(n,p)`, `mu = n p`, and `a >= 0`, then

\[
  \Pr\{S - \mu \geq a\}
    \leq \exp\!\left\{-\frac{a^2}{2\mu+a}\right\}.
\]

This is
`ProbabilityTheory.measure_map_cast_binomial_sub_mean_ge_le_exp_neg_sq_div_two_mul_add`.
The corresponding `HasLaw` declaration applies on an arbitrary sample space.
