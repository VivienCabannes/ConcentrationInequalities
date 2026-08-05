# Binomial moment-generating function

For `S` with real-valued binomial law `Bin(n,p)`,

\[
  \operatorname{mgf}_S(t) = (1 + p(\exp(t) - 1))^n
  \leq \exp\!\left(np(\exp(t) - 1)\right).
\]

These are `ProbabilityTheory.mgf_id_map_cast_binomial` and
`ProbabilityTheory.mgf_id_map_cast_binomial_le_exp`, valid for every real
tilt.
