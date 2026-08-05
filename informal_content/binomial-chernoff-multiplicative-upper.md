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
