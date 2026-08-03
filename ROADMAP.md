# Concentration Formalization Roadmap

## Scope

Develop upstream-sized Mathlib results for scalar, finite-dimensional vector,
and finite-dimensional Hermitian-matrix concentration. Reuse the existing MGF,
CGF, Chernoff, sub-Gaussian, Hoeffding, and Azuma-Hoeffding infrastructure.

The initial matrix route uses finite epsilon nets. Sharp trace-MGF results and
infinite-dimensional operator concentration are deferred.

## Target Order

1. `scalar.two_sided_subgaussian_tail` - absolute tail from Mathlib's one-sided
   `HasSubgaussianMGF` bound. Complete.
2. `scalar.bounded_hoeffding` - identify a concrete user-facing gap after
   auditing Mathlib's existing bounded-variable and sum theorems. Next audit.
3. `scalar.weighted_hoeffding` - deterministic weighted sums.
4. `scalar.empirical_mean_hoeffding` - averages of independent variables.
5. `scalar.finite_family_max` - finite maximum via a union bound.
6. `vector.norm_tail_via_net` - norm recovery from weak sub-Gaussian bounds.
7. `matrix.hermitian_quadratic_form_net` - extremal eigenvalue via a net.
8. `matrix.hoeffding_via_net` - dimension-dependent matrix Hoeffding.

## Working Rule

- Audit the pinned Mathlib source before specifying a target.
- Record its exact theorem, dependencies, existing API, proof outline, and
  acceptance criteria in a target Markdown file.
- Create a Lean module only when implementation starts; never commit a
  placeholder theorem.
- Require `lake build`, `#lint`, a standard-axiom report, and mathematical/API
  review before marking a target complete.

## Pin

Lean and Mathlib are pinned to `v4.32.2`; Mathlib resolves to
`905b95818eb32af7874a58b427f50c1711a5e96c`. The earlier planning audit used
`e76b996718f27fb278e4f046c7e94537e033fb92`.
