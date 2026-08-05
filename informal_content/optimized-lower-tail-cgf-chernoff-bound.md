# Optimized lower-tail CGF Chernoff bound

Let `mu` be a finite measure, let `X` be real-valued, and let `epsilon` be
real. If `exp(-t X)` is integrable for every `t >= 0`, then

\[
  \mu_{\mathbb R}\{X \leq \epsilon\}
    \leq \inf_{t \geq 0}
      \exp\!\left(t\epsilon + \operatorname{cgf}_{X,\mu}(-t)\right).
\]

If `cgf(-t) <= psi(t)` for all such `t`, the CGF in the infimum may be replaced
by `psi`. These are
`ProbabilityTheory.measure_le_le_iInf_exp_cgf` and
`ProbabilityTheory.measure_le_le_iInf_exp_of_cgf_neg_le`.

More generally, `measure_le_le_iInf_exp_of_cgf_le_on` optimizes over any
specified nonempty set of nonpositive tilts. This covers CGF estimates that
hold only above a finite negative cutoff.
