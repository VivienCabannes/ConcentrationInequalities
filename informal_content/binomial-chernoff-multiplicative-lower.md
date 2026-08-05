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
