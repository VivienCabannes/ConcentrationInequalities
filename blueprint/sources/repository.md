---
kind: source
status: adopted
---

# Repository-Grounded Planning Scope

This project formalizes a canonical catalog of nonasymptotic concentration
inequalities as small, Mathlib-oriented contributions. The detailed catalog is
the [coverage contract](../coverage/README.md); the [roadmap](../roadmap/README.md)
gives its dependency order. The committed target
packets, and committed blueprint nodes when present, are expanded only after
target-level API audits.

## Meaning of Broad Coverage

"Almost all" means that every major family in the fixed catalog has a reusable
representative theorem and its standard forms. It is not a literal claim about
every inequality ever named in the literature. Variants that differ only by a
constant, notation, or immediate specialization do not require separate core
proofs.

The catalog is anchored in standard references on concentration of measure,
high-dimensional probability, empirical processes, martingales, and random
matrices. New specialized results may be added, but do not silently redefine
the completion criterion.

## Implemented Repository Results

- Kernel and scalar two-sided sub-Gaussian tail bounds.
- Cantelli's one-sided variance inequality.
- Bounded Hoeffding for finite independent sums.
- Weighted Hoeffding for arbitrary signed deterministic weights.
- Empirical-mean Hoeffding with varying and common ranges.
- Finite-family maximum tails for sub-Gaussian variables.
- Optimized upper- and lower-tail CGF Chernoff bounds, including supplied
  envelopes on restricted tilt domains.
- Exact Bernoulli/binomial MGFs and upper/lower multiplicative and additive
  binomial Chernoff bounds, including absolute-deviation forms.

## Stable repository locations

The theorem-sized blueprint nodes are grounded in the following reviewed
target packets and their adjacent Lean modules:

- `Concentration/Scalar/Cantelli.md`
- `Concentration/Scalar/TwoSidedSubgaussian.md`
- `Concentration/Scalar/BoundedHoeffding.md`
- `Concentration/Scalar/WeightedHoeffding.md`
- `Concentration/Scalar/EmpiricalMeanHoeffding.md`
- `Concentration/Scalar/FiniteFamilyMaximum.md`
- `Concentration/Scalar/OptimizedChernoff.md`
- `Concentration/Scalar/BernoulliBinomialMGF.md`
- `Concentration/Scalar/BinomialMultiplicativeChernoff.md`
- `Concentration/Scalar/BinomialAdditiveChernoff.md`

Reused foundations are checked against the pinned Mathlib modules
`Probability/Moments/Basic.lean`, `Probability/Moments/SubGaussian.lean`,
`Probability/Moments/Variance.lean`, and the Bernoulli and binomial
distribution modules. The repository pin is recorded in the roadmap.

## Included Canonical Families

- Scalar moment, variance, union, and optimized Chernoff bounds.
- Sub-Gaussian, sub-gamma, sub-exponential, sub-Weibull, Hoeffding, Bennett,
  Bernstein, empirical Bernstein, and multiplicative Bernoulli bounds.
- Bounded-difference, entropy-method, Efron-Stein, and product-space
  concentration.
- Azuma-Hoeffding, Freedman, self-normalized, maximal, and time-uniform
  martingale concentration.
- Gaussian Lipschitz concentration, finite-dimensional isoperimetric
  consequences, chi-square tails, and Hanson-Wright quadratic-form bounds.
- Sampling-without-replacement and hypergeometric concentration.
- Finite metric nets, vector norm concentration, empirical processes,
  Rademacher/VC bounds, DKW/Massart, and empirical covariance concentration.
- Finite-dimensional Hermitian and rectangular matrix Chernoff, Hoeffding,
  Bernstein, Bennett, Azuma, and Freedman inequalities, including both net-based
  intermediate bounds and sharp trace-MGF results.
- Representative heavy-tail truncation, dependency-graph, mixing,
  U-statistic, Gaussian-process, and sequential concentration results.

## Reuse Boundary

Existing Mathlib results are dependencies and catalog entries, not work to
duplicate. The current reuse baseline includes:

- Markov, Chebyshev, union, Borel-Cantelli, MGF/CGF Chernoff, and independent
  finite-sum factorization results.
- Sub-Gaussian and conditional sub-Gaussian structures and one-sided tails.
- Conditional expectation, martingales, stopping, and generic maximal
  inequalities.
- Layer-cake and Gamma integrals, covering numbers, compact finite-dimensional
  spheres, operator norms, Rayleigh quotients, and Hermitian spectral theory.

Every target packet must distinguish an exact Mathlib match, a near match that
needs a small adapter, and a genuinely absent theorem.

## Staged but Included

The following are part of the canonical catalog but deliberately occur late
because their prerequisites are expensive:

- Sharp trace-MGF matrix concentration and intrinsic-dimension refinements.
- Self-normalized and time-uniform confidence-sequence bounds.
- Representative dependent-sequence, U-statistic, and Gaussian-process bounds.
- Dudley entropy bounds and other process-level consequences of metric entropy.

Deferral in the dependency order does not count these families as complete.

## Excluded from the Completion Claim

- Infinite-dimensional noncommutative probability and operator-algebra
  concentration.
- Full general theories of large deviations, optimal transport, log-Sobolev
  inequalities, or geometric isoperimetry.
- Continuous-time semimartingale concentration in full generality.
- Exhaustive treatment of all dependence coefficients, mixture boundaries,
  optimal constants, equality cases, and distribution-specific refinements.
- Domain application libraries whose reusable concentration theorem is already
  present.

## Canonical Reference Set

- Boucheron, Lugosi, and Massart, *Concentration Inequalities*.
- Vershynin, *High-Dimensional Probability*.
- Wainwright, *High-Dimensional Statistics*.
- Ledoux, *The Concentration of Measure Phenomenon*.
- de la Pena, Lai, and Shao, *Self-Normalized Processes*.
- Tropp, *An Introduction to Matrix Concentration Inequalities*.
- Howard et al., *Time-Uniform Chernoff Bounds via Nonnegative
  Supermartingales*.

## Planning Discipline

Family names in the scope are not proof tasks. Before dispatch, each family is
split into upstream-sized definitions, lemmas, and theorems with exact Mathlib
declarations, real dependency edges, a proof outline, and acceptance criteria.
No Lean placeholder module is created merely to make the catalog look covered.
