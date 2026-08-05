---
kind: node
declaration: theorem
statement: formalized
proof: formalized
lean: ProbabilityTheory.measure_le_le_iInf_exp_of_cgf_le_on, ProbabilityTheory.measure_le_le_iInf_exp_cgf, ProbabilityTheory.measure_le_le_iInf_exp_of_cgf_neg_le
---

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

## Depends on

- [Cumulant-generating function](cumulant-generating-function.md)

## Proof depends on

- [Lower-tail CGF Chernoff bound](lower-tail-cgf-chernoff-bound.md)

## Sources and planning

- [Repository source map](../../sources/repository.md)
- [Roadmap](../README.md)
- [Coverage contract](../../coverage/README.md)
