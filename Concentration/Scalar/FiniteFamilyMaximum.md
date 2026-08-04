# Finite-Family Maximum Tail Bound

- ID: `scalar.finite_family_max`
- Status: complete
- Dependency: `scalar.two_sided_subgaussian_tail`
- Module: `Concentration/Scalar/FiniteFamilyMaximum.lean`
- Intended upstream file: `Mathlib/Probability/Moments/SubGaussian.lean`

## Theorem

For a nonempty finite family in which `X i` has sub-Gaussian MGF parameter
`c i`, the tail of `max i in s, |X i|` is bounded by

```text
sum i in s, 2 * exp (-epsilon^2 / (2 * c i)).
```

If every parameter is `c`, the bound is

```text
2 * s.card * exp (-epsilon^2 / (2 * c)).
```

The declaration is `HasSubgaussianMGF.measure_finset_sup_abs_ge_le`. It does
not assume independence.

## Existing API and Proof

Use `Finset.le_sup'_iff` to identify the maximum event with a finite union,
apply `measureReal_biUnion_finset_le`, and bound each summand with
`HasSubgaussianMGF.measure_abs_ge_le`.

## Acceptance

- The general and common-parameter conclusions are both available.
- No unnecessary measurability or independence hypothesis is introduced.
- `lake build`, Mathlib `#lint`, and the standard-axiom check pass.

