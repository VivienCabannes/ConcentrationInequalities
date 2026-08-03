# Two-Sided Scalar Sub-Gaussian Tail

- ID: `scalar.two_sided_subgaussian_tail`
- Status: complete
- Dependencies: none
- Module: `Concentration/Scalar/TwoSidedSubgaussian.lean`
- Intended upstream file: `Mathlib/Probability/Moments/SubGaussian.lean`

## Theorem

For a kernel with a sub-Gaussian MGF and every `epsilon >= 0`,

```lean
lemma measure_abs_ge_le
    (h : HasSubgaussianMGF X c κ ν) {ε : ℝ} (hε : 0 ≤ ε) :
    ∀ᵐ ω' ∂ν, (κ ω').real {ω | ε ≤ |X ω|} ≤
      2 * exp (-ε ^ 2 / (2 * c))
```

The scalar theorem `HasSubgaussianMGF.measure_abs_ge_le` is the constant-kernel
specialization. The MGF hypothesis supplies integrability and measurability. It
forces zero mean when the measure is a probability measure, but not for every
sub-probability measure accepted by this more general statement.

## Existing API

Verified at Mathlib `v4.32.2` (`905b95818eb32af7874a58b427f50c1711a5e96c`):

- `Kernel.HasSubgaussianMGF.measure_ge_le`
- `Kernel.HasSubgaussianMGF.neg`
- `HasSubgaussianMGF_iff_kernel`
- `MeasureTheory.measureReal_union_le`
- `le_abs`

No two-sided theorem was present. The relevant signatures also match planning
commit `e76b996718f27fb278e4f046c7e94537e033fb92` and the 2026-08-03 remote head.

## Proof

Rewrite the absolute-tail event as the union of the upper tails of `X` and
`-X`. Apply `measureReal_union_le`, invoke the existing one-sided result for
`h` and `h.neg`, and normalize the sum with `ring`. The scalar result follows
through `HasSubgaussianMGF_iff_kernel`.

## References

- Mathlib's `Probability.Moments.SubGaussian` module documentation.
- Roman Vershynin, *High-Dimensional Probability*, section 2.5.

## Acceptance

- Narrow owning import; no proof placeholders or new axioms.
- `lake build` and Mathlib `#lint` pass.
- Axiom set: `[propext, Classical.choice, Quot.sound]`.
- Mathematical review confirms the constants and the `c = 0`, `epsilon = 0`
  edge cases.
