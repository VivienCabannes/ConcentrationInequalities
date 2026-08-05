---
kind: coverage
status: in-progress
---

# Canonical Concentration Coverage

This checklist defines the practical meaning of broad coverage for the
repository. It tracks mathematical families, not every syntactic corollary.

Status values:

- `DONE`: proved in this repository.
- `REUSE`: an adequate Mathlib result exists and should be indexed, not copied.
- `PLAN`: a new formalization target in Waves 0-5.
- `LATER`: included, but intentionally scheduled in Wave 6 or after expensive
  prerequisites.
- `OUT`: excluded from the completion claim.

## Foundations and Scalar Bounds

| Status | Family | Representative coverage |
| --- | --- | --- |
| `REUSE` | Markov and moment Markov | Nonnegative and absolute-moment forms |
| `REUSE` | Chebyshev | Variance and extended-variance forms |
| `DONE` | Cantelli | One-sided variance bound for strictly positive thresholds |
| `REUSE` | Union and Borel-Cantelli | Finite/countable union and standard limsup forms |
| `REUSE` | Exponential Chernoff | MGF/CGF upper and lower tails |
| `DONE` | Optimized Chernoff | Upper/lower infimum-over-tilts forms for raw CGFs and supplied envelopes |
| `DONE` | Two-sided sub-Gaussian tail | Kernel and scalar absolute-tail forms |
| `DONE` | Bounded Hoeffding | Upper, lower, and two-sided independent finite sums |
| `DONE` | Weighted Hoeffding | Upper, lower, and two-sided signed deterministic weights |
| `DONE` | Empirical-mean Hoeffding | Upper, lower, and two-sided varying/common ranges |
| `DONE` | Finite-family maximum | Absolute maximum by a union bound |
| `PLAN` | Hoeffding specializations | Iid and range-normalized corollaries |
| `PLAN` | Bernoulli Chernoff | Multiplicative and one-/two-sided additive binomial forms complete; binary-KL forms planned |
| `PLAN` | Bennett | Bounded independent sums and empirical means |
| `PLAN` | Bernstein | Bounded/sub-exponential sums, weighted sums, and empirical means |
| `PLAN` | Empirical Bernstein | Observable-variance bounded-sample form |

## Tail-Class Calculus

| Status | Family | Representative coverage |
| --- | --- | --- |
| `REUSE` | Sub-Gaussian MGF | Existing Mathlib structure, closure, sums, and one-sided tails |
| `PLAN` | Sub-Gaussian equivalences | Tails, moments, variance, exponential square, and centered MGF |
| `PLAN` | Sub-gamma | Definition, closure, sums, and Bernstein-form tails |
| `PLAN` | Sub-exponential | Psi-one/moment/MGF interfaces, centering, products, and sums |
| `PLAN` | Sub-Weibull | Representative moment/tail equivalence and sum bound |
| `PLAN` | Heavy-tail truncation | Fuk-Nagaev/Nagaev representative for independent sums |

## Product Spaces and Martingales

| Status | Family | Representative coverage |
| --- | --- | --- |
| `REUSE` | Conditional sub-Gaussian API | Conditional MGF and existing sum machinery |
| `PLAN` | Azuma-Hoeffding | Bounded increments, two-sided, and maximal forms |
| `PLAN` | McDiarmid | Coordinate-reveal Doob martingale and bounded differences |
| `PLAN` | Efron-Stein | Independent replacement variance bound |
| `PLAN` | Entropy method | Tensorization and bounded-variance/BLM consequences |
| `PLAN` | Bousquet/Talagrand product bounds | Variance-sensitive bounded product-space functionals |
| `PLAN` | Freedman | Predictable quadratic variation and bounded increments |
| `LATER` | Self-normalized martingales | Canonical de la Pena-type bound |
| `LATER` | Time-uniform concentration | Ville, mixtures, stitched bounds, and confidence sequences |

## Gaussian, Geometric, and Quadratic Bounds

| Status | Family | Representative coverage |
| --- | --- | --- |
| `PLAN` | Gaussian Lipschitz concentration | Finite-dimensional standard Gaussian measure |
| `PLAN` | Gaussian isoperimetric consequences | Set enlargement and Lipschitz corollaries |
| `PLAN` | Sphere concentration | A finite-dimensional Levy-lemma representative |
| `PLAN` | Chi-square concentration | Laurent-Massart upper and lower tails |
| `PLAN` | Hanson-Wright | Independent sub-Gaussian quadratic forms |
| `LATER` | Higher-order chaos | One representative beyond quadratic forms |

## Sampling and Empirical Processes

| Status | Family | Representative coverage |
| --- | --- | --- |
| `PLAN` | Sampling without replacement | Hoeffding comparison and Serfling correction |
| `PLAN` | Hypergeometric tails | Additive and multiplicative standard forms |
| `PLAN` | Symmetrization | Expected and high-probability empirical-process forms |
| `PLAN` | Rademacher contraction | Lipschitz contraction and finite-class/Massart lemma |
| `PLAN` | Uniform empirical concentration | Bounded class with variance-sensitive refinement |
| `PLAN` | DKW/Massart | Uniform empirical-CDF deviation |
| `PLAN` | VC bounds | One canonical shatter-coefficient/uniform-deviation theorem |
| `LATER` | PAC-Bayes/information method | Donsker-Varadhan adapter and a canonical PAC-Bayes bound |

## Vectors and Covariance

| Status | Family | Representative coverage |
| --- | --- | --- |
| `PLAN` | Finite Euclidean nets | Cardinality and linear norm recovery |
| `PLAN` | Weak-to-strong vector tails | Norm tail from directional sub-Gaussian control |
| `PLAN` | Expected vector norm | Tail integration after the norm-tail result |
| `PLAN` | Vector empirical means | Finite-dimensional sub-Gaussian mean bound |
| `PLAN` | Bounded empirical covariance | Operator norm via scalar Bernstein and a net |
| `PLAN` | Sub-Gaussian empirical covariance | Square/product control and effective sample size |
| `LATER` | Hilbert/Banach representatives | A Pinelis-type norm concentration result |

## Matrix Concentration

| Status | Family | Representative coverage |
| --- | --- | --- |
| `PLAN` | Net-based matrix Hoeffding | Hermitian spectral norm and valid eigenvalue corollaries |
| `PLAN` | Net-based matrix Bernstein | Hermitian fixed-direction and spectral-norm forms |
| `PLAN` | Matrix Chernoff | Sharp trace-MGF PSD sum bound |
| `PLAN` | Matrix Hoeffding | Sharp trace-MGF Hermitian bound |
| `PLAN` | Matrix Bennett/Bernstein | Variance-sensitive Hermitian sum bounds |
| `PLAN` | Matrix Azuma/Freedman | Adapted Hermitian difference sequences |
| `PLAN` | Rectangular dilation | Singular-value versions from Hermitian dilation |
| `LATER` | Intrinsic dimension | Effective-rank refinements after base trace-MGF results |
| `OUT` | Infinite-dimensional operators | General operator-algebra/noncommutative probability theory |

## Dependence, Processes, and Structured Statistics

| Status | Family | Representative coverage |
| --- | --- | --- |
| `LATER` | Dependency graphs | One bounded-variable representative |
| `LATER` | Weak dependence | m-dependent plus one specified mixing condition |
| `LATER` | Exchangeable pairs | One concentration theorem via Stein's method |
| `LATER` | U-statistics | Bounded-kernel representative |
| `LATER` | Gaussian processes | Borell-TIS and standard comparison inequalities |
| `LATER` | Entropy/chaining | Dudley entropy integral and one generic-chaining endpoint |
| `OUT` | General continuous-time theory | Arbitrary semimartingales and stochastic PDEs |

## Completion Rule

A row becomes `DONE` only when its target declarations compile, pass lint and
axiom review, and receive mathematical and API review. A family with both base
and refined rows is not complete merely because a weaker substitute exists; in
particular, finite-net matrix bounds do not complete the sharp trace-MGF rows.
