---
kind: node
declaration: theorem
statement: formalized
proof: formalized
lean: ProbabilityTheory.measure_ge_le_iInf_exp_of_cgf_le_on, ProbabilityTheory.measure_ge_le_iInf_exp_cgf, ProbabilityTheory.measure_ge_le_iInf_exp_of_cgf_le
---

# Optimized upper-tail CGF Chernoff bound

Let `mu` be a finite measure, let `X` be real-valued, and let `epsilon` be
real. If `exp(t X)` is integrable for every `t >= 0`, then

\[
  \mu_{\mathbb R}\{X \geq \epsilon\}
    \leq \inf_{t \geq 0}
      \exp\!\left(-t\epsilon + \operatorname{cgf}_{X,\mu}(t)\right).
\]

If `cgf(t) <= psi(t)` for all such `t`, the CGF in the infimum may be replaced
by `psi`. These are
`ProbabilityTheory.measure_ge_le_iInf_exp_cgf` and
`ProbabilityTheory.measure_ge_le_iInf_exp_of_cgf_le`.

More generally, `measure_ge_le_iInf_exp_of_cgf_le_on` optimizes over any
specified nonempty set of nonnegative tilts. This covers CGF estimates that
hold only below a finite cutoff.

## Depends on

- [Cumulant-generating function](cumulant-generating-function.md)

## Proof depends on

- [Upper-tail CGF Chernoff bound](upper-tail-cgf-chernoff-bound.md)

## Sources and planning

- [Repository source map](../../sources/repository.md)
- [Roadmap](../README.md)
- [Coverage contract](../../coverage/README.md)
