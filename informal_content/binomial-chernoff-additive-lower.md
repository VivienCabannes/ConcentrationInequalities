# Lower additive binomial Chernoff bound

If `S` has binomial law `Bin(n,p)`, `mu = n p`, and `a >= 0`, then

\[
  \Pr\{S - \mu \leq -a\}
    \leq \exp\!\left\{-\frac{a^2}{2\mu}\right\}.
\]

This is
`ProbabilityTheory.measure_map_cast_binomial_sub_mean_le_neg_le_exp_neg_sq_div_two_mul`.
It covers deviations above the mean through the nonnegative support of the
binomial law and has a corresponding `HasLaw` declaration. When `mu = 0`,
Lean's totalized real division makes the displayed right-hand side equal to
one.
