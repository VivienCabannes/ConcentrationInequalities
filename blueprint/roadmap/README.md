---
kind: roadmap
status: active
---

# Concentration Formalization Roadmap

## Goal and Coverage Contract

Develop upstream-sized Mathlib results for the canonical families of
nonasymptotic concentration inequalities. "Almost all" means representative
coverage of the families listed in the [coverage contract](../coverage/README.md), together with their standard
one-sided, two-sided, weighted-sum, and empirical-mean forms when those are
mathematically distinct. It does not mean every named refinement, choice of
constants, or distribution-specific corollary in the literature.

The repository reuses Mathlib declarations when they already state the needed
result. Such declarations are indexed as dependencies, not copied under new
names. New Lean modules are reserved for missing mathematical statements or
small assemblies that are plausible upstream contributions.

The theorem-sized Markdown pages are published as two blueprint chapters:

- [Probability and Chernoff foundations](foundations/README.md) records the
  reused definitions, factorization results, and generic Chernoff bounds.
- [Scalar concentration inequalities](scalar/README.md) records the concrete
  variance, sub-Gaussian, Hoeffding, Bernoulli, and binomial results.

The [mapped milestone index](milestones/README.md) preserves the broader coarse
family clusters and their candidate members. It remains planning context rather
than part of the machine-checked theorem DAG.

## Current Completed Targets

Completed scalar targets:

1. `scalar.cantelli` - Cantelli's one-sided variance inequality for every
   strictly positive threshold.
2. `scalar.two_sided_subgaussian_tail` - kernel and scalar absolute-tail bounds
   from Mathlib's one-sided `HasSubgaussianMGF` bound.
3. `scalar.bounded_hoeffding` - upper tail for centered finite sums of
   independent bounded variables.
4. `scalar.bounded_hoeffding_lower_tail` - matching bounded-sum lower tail.
5. `scalar.bounded_hoeffding_two_sided` - bounded-sum absolute deviation.
6. `scalar.weighted_hoeffding` - upper tail for arbitrary signed deterministic
   weights.
7. `scalar.weighted_hoeffding_lower_tail` - matching weighted lower tail.
8. `scalar.weighted_hoeffding_two_sided` - weighted absolute deviation.
9. `scalar.empirical_mean_hoeffding` - varying-width and common-interval upper
   tails for empirical means.
10. `scalar.empirical_mean_hoeffding_lower_tail` - varying-width lower tail.
11. `scalar.empirical_mean_hoeffding_lower_tail_common_interval` - common-range
    lower-tail specialization.
12. `scalar.empirical_mean_hoeffding_two_sided` - varying-width absolute
    deviation.
13. `scalar.empirical_mean_hoeffding_two_sided_common_interval` - common-range
    absolute-deviation specialization.
14. `scalar.finite_family_max` - finite maxima through a union bound.
15. `scalar.optimized_chernoff_upper` - upper-tail CGF optimization over a
    supplied nonnegative tilt domain, with full-half-line forms.
16. `scalar.optimized_chernoff_lower` - lower-tail CGF optimization over a
    supplied nonpositive tilt domain, with full-half-line forms.
17. `scalar.bernoulli_mgf` - exact MGF of a two-point Bernoulli measure.
18. `scalar.binomial_mgf` - exact real-valued binomial MGF and its exponential
    envelope for every real tilt.
19. `scalar.binomial_chernoff_multiplicative_upper` - `klFun`-rate and quadratic
    upper multiplicative binomial tails, including `HasLaw` adapters.
20. `scalar.binomial_chernoff_multiplicative_lower` - `klFun`-rate and quadratic
    lower multiplicative binomial tails on the full closed deviation interval.
21. `scalar.binomial_chernoff_additive_upper` - upper centered binomial tails
    for every nonnegative additive deviation.
22. `scalar.binomial_chernoff_additive_lower` - lower centered binomial tails,
    including deviations larger than the mean.
23. `scalar.binomial_chernoff_additive_two_sided` - asymmetric and factor-two
    absolute-deviation binomial tails.

Each target has a compiling Lean implementation without proof placeholders or
new axioms. Remaining family headings must be split into theorem-sized target
packets before proof dispatch.

## Reused Mathlib Foundation

The following are prerequisites to audit and index, not default reimplementation
targets:

- Markov and Chebyshev inequalities, finite and countable union bounds, and
  Borel-Cantelli lemmas.
- MGF and CGF definitions, exponential Markov-Chernoff bounds, and independent
  finite-sum factorization.
- The existing sub-Gaussian and conditional sub-Gaussian APIs, including the
  current one-sided Chernoff and Azuma-Hoeffding machinery.
- Conditional expectation, filtrations, martingales, stopping times, optional
  stopping, and generic maximal inequalities.
- Layer-cake formulas, real-power integrals, Gamma identities, finite covers,
  covering numbers, finite-dimensional compactness, and spectral geometry.

If an audit finds only a near match, the target packet must record the exact API
gap before a wrapper or strengthening is added.

## Dependency-Ordered Waves

Work within a wave may proceed in parallel. A later wave may start as soon as
its actual theorem-level dependencies, rather than every item in an earlier
wave, are complete.

### Wave 0: Scalar Baseline and Catalog Adapters

- Index the Mathlib forms of Markov, Chebyshev, union, Chernoff, and the existing
  conditional sub-Gaussian inequalities.
- Cantelli's one-sided variance inequality is complete as `scalar.cantelli`.
- Index the completed lower-tail and two-sided bounded, weighted, and
  empirical-mean Hoeffding corollaries.
- Optimized upper and lower Chernoff interfaces over supplied CGF bounds are
  complete as `scalar.optimized_chernoff_upper` and
  `scalar.optimized_chernoff_lower`.
- Bernoulli and binomial MGFs and the multiplicative, additive, and two-sided
  binomial Chernoff bounds are complete. Add the binary-KL forms.

### Wave 1: Light-Tailed Scalar Calculus

Two branches should be developed independently where possible:

- Sub-Gaussian tails, moment growth, variance bounds, exponential-square
  integrability, and converse centered-MGF implications.
- Sub-gamma and sub-exponential definitions, scaling, centering, addition,
  independent sums, and tail conversion.

From the second branch, prove bounded-variable Bennett and Bernstein bounds,
weighted and empirical-mean Bernstein bounds, and empirical Bernstein bounds.
Bounded Bernstein must depend directly on MGF/Chernoff lemmas; it must not wait
for the full sub-Gaussian characterization package. Product and square lemmas
for sub-Gaussian variables may be developed afterward for covariance and
quadratic-form applications.

### Wave 2: Martingales, Product Spaces, and Metric Nets

Develop these branches in parallel:

- Conditional Hoeffding MGF control, bounded-increment Azuma-Hoeffding,
  two-sided and maximal forms, coordinate-reveal Doob martingales, and
  McDiarmid's bounded-difference inequality.
- Conditional Bernstein control, predictable quadratic variation,
  exponential supermartingales, and Freedman's inequality.
- Independent resampling and Efron-Stein variance control, followed by the
  entropy method, bounded-variance inequalities, and Bousquet-type product-space
  concentration.
- Finite nets as `Finset`s, explicit Euclidean sphere-net cardinalities, linear
  norm recovery, and Hermitian quadratic-form norm recovery.

The finite-net branch depends only on finite-dimensional geometry and can start
without the scalar Bernstein or martingale branches.

### Wave 3: Gaussian, Quadratic, and Finite-Population Bounds

- Gaussian concentration for Lipschitz functions and finite-dimensional
  Gaussian isoperimetric consequences.
- Chi-square/Laurent-Massart bounds and the Hanson-Wright inequality for
  sub-Gaussian quadratic forms.
- Hoeffding and Serfling bounds for sampling without replacement, plus standard
  hypergeometric tail corollaries.
- Representative sub-Weibull and truncation/Nagaev inequalities for heavy-tailed
  independent sums.

This wave may introduce narrowly scoped analytic or product-measure lemmas, but
not a general-purpose isoperimetric or functional-inequality library unless a
target genuinely requires it.

### Wave 4: Vectors, Empirical Processes, and Covariance

- Weakly sub-Gaussian finite-dimensional vectors and norm tails via finite nets.
- Expected vector norms by tail integration, followed by empirical-mean norm
  bounds. Tail integration is not a dependency of the norm-tail theorem itself.
- Symmetrization, Rademacher averages, contraction, the finite-class/Massart
  lemma, and uniform bounded empirical-process concentration.
- Dvoretzky-Kiefer-Wolfowitz/Massart and representative VC uniform-deviation
  bounds.
- Empirical covariance: first the bounded-vector theorem from scalar Bernstein
  and nets, then the sub-Gaussian theorem after square/product exponential
  integrability is available.

### Wave 5: Finite-Dimensional Matrix Concentration

- Fixed-direction and finite-net Hermitian matrix Hoeffding and Bernstein
  inequalities, including spectral-norm and justified extremal-eigenvalue forms.
- Trace-MGF infrastructure needed for sharp matrix Chernoff, Hoeffding,
  Bennett/Bernstein, Azuma, and Freedman inequalities.
- Rectangular variants through self-adjoint dilation and intrinsic-dimension or
  effective-rank refinements after the base Hermitian theorems.

The finite-net results are useful intermediate theorems, but they do not count
as coverage of the sharp trace-MGF matrix family.

### Wave 6: Sequential, Dependent, and Process-Level Representatives

- Ville's inequality, mixture/supermartingale bounds, confidence sequences, and
  representative self-normalized martingale inequalities.
- Canonical bounds for dependency graphs, m-dependent sequences, and one
  quantitatively specified mixing condition.
- Representative concentration for U-statistics and bounded combinatorial
  functionals.
- Finite-dimensional Gaussian-process comparison and concentration results,
  followed by Dudley entropy bounds when the required separability and
  measurability infrastructure is available.

These are representative endpoints, not a promise to formalize every
dependence coefficient, mixture boundary, or stochastic-process variant.

## Practical Scope and Exclusions

The canonical catalog is maintained in the [coverage contract](../coverage/README.md) against a fixed reference
set. Adding a newly published or highly specialized inequality does not make an
otherwise complete catalog incomplete.

The following remain outside the practical scope unless separately proposed:

- Infinite-dimensional noncommutative probability and operator-algebra
  concentration.
- A complete theory of large deviations, transportation inequalities,
  log-Sobolev inequalities, or geometric isoperimetry.
- Continuous-time semimartingale concentration in full generality.
- Every optimal constant, equality characterization, historical variant, and
  distribution-specific special case.
- Application libraries for random graphs, compressed sensing, learning
  algorithms, or randomized numerical linear algebra beyond reusable
  concentration theorems.

## Working Rule

- Audit the pinned Mathlib source before specifying a target.
- Record the exact theorem, dependencies, existing API, proof outline,
  reference, and acceptance criteria in a target Markdown file.
- Split family headings into theorem-sized DAG nodes with only real
  dependencies; avoid family-level edges that serialize independent work.
- Create a Lean module only when implementation starts; never commit a
  placeholder theorem.
- Prefer a reusable abstract inequality followed by small standard corollaries.
- Require `lake build`, `#lint`, a standard-axiom report, and mathematical/API
  review before marking a target complete.

## Pin

Lean and Mathlib are pinned to `v4.32.2`; Mathlib resolves to
`905b95818eb32af7874a58b427f50c1711a5e96c`. The earlier planning audit used
`e76b996718f27fb278e4f046c7e94537e033fb92`.
