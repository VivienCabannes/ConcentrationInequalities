# Two-sided additive binomial Chernoff bound

If `S` has binomial law `Bin(n,p)`, `mu = n p`, and `a >= 0`, then

\[
  \Pr\{|S-\mu| \geq a\}
    \leq \exp\!\left\{-\frac{a^2}{2\mu+a}\right\}
       + \exp\!\left\{-\frac{a^2}{2\mu}\right\}.
\]

It also satisfies the common-rate bound

\[
  \Pr\{|S-\mu| \geq a\}
    \leq 2\exp\!\left\{-\frac{a^2}{2\mu+a}\right\}.
\]

The declarations are
`ProbabilityTheory.measure_abs_map_cast_binomial_sub_mean_ge_le_exp_add_exp`
and
`ProbabilityTheory.measure_abs_map_cast_binomial_sub_mean_ge_le_two_mul_exp_neg_sq_div_two_mul_add`.
Both also have `HasLaw` forms.

At `mu = 0`, totalized division makes the lower-tail term in the asymmetric
formula equal to one. The factor-two theorem is proved separately from support
and retains the nontrivial upper-tail rate.
