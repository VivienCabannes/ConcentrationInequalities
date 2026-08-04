# Bounded Hoeffding Inequality

- ID: `scalar.bounded_hoeffding`
- Status: complete
- Dependencies: Mathlib's sub-Gaussian sum and bounded-variable MGF results
- Module: `Concentration/Scalar/BoundedHoeffding.lean`
- Intended upstream file: `Mathlib/Probability/Moments/SubGaussian.lean`

## Theorem

For independent real random variables `X i`, each almost everywhere measurable
and almost surely in `[a i, b i]`, and every `epsilon >= 0`,

```lean
lemma measure_sum_sub_integral_ge_le_of_iIndepFun_of_mem_Icc
    {ι : Type*} {X : ι → Ω → ℝ} (h_indep : iIndepFun X μ)
    {a b : ι → ℝ} {s : Finset ι}
    (hX : ∀ i ∈ s, AEMeasurable (X i) μ)
    (hX_mem : ∀ i ∈ s, ∀ᵐ ω ∂μ, X i ω ∈ Set.Icc (a i) (b i))
    {ε : ℝ} (hε : 0 ≤ ε) :
    μ.real {ω | ε ≤ ∑ i ∈ s, (X i ω - μ[X i])} ≤
      exp (-2 * ε ^ 2 / ∑ i ∈ s, (b i - a i) ^ 2)
```

## Existing API

Verified at Mathlib `v4.32.2` (`905b95818eb32af7874a58b427f50c1711a5e96c`):

- `hasSubgaussianMGF_of_mem_Icc`
- `HasSubgaussianMGF.measure_sum_ge_le_of_iIndepFun`
- `iIndepFun.comp`

Mathlib has no theorem composing these results into a bounded-variable
finite-sum tail bound.

The module also exposes the matching lower-tail theorem
`measure_sum_sub_integral_le_neg_le_of_iIndepFun_of_mem_Icc` with the same
right-hand side and the two-sided theorem
`measure_abs_sum_sub_integral_ge_le_of_iIndepFun_of_mem_Icc` with the expected
factor `2`.

## Proof

Center every `X i`, transport independence through the measurable translations,
apply Hoeffding's MGF lemma to each bounded variable, invoke the existing
sub-Gaussian finite-sum tail inequality, and normalize its `NNReal` parameter to
the textbook constant. The normalization also covers a zero total squared range
under Lean's division convention.

The lower tail follows by negating the sub-Gaussian sum. Applying the scalar
absolute-tail theorem to the same sum gives the two-sided form.

## References

- Wassily Hoeffding,
  *Probability Inequalities for Sums of Bounded Random Variables* (1963).
- Roman Vershynin, *High-Dimensional Probability*, section 2.2.

## Acceptance

- Narrow owning import; no proof placeholders or new axioms.
- `lake build` and Mathlib `#lint` pass.
- Axiom set is limited to Mathlib's standard classical axioms.
- Mathematical review confirms centering, independence transport, constants,
  and the zero-width and empty-sum edge cases.
