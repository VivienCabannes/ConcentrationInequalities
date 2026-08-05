---
kind: roadmap
status: mapped
---

# Information-theoretic and PAC-Bayes concentration

[Milestone index](README.md) · [Roadmap](../README.md) · [Coverage contract](../../coverage/README.md) · [Repository scope](../../sources/repository.md)

Change-of-measure concentration interfaces based on relative entropy, culminating in a canonical PAC-Bayes generalization inequality.

## Legacy cluster metadata

- Cluster kind: `theorem`
- Legacy tier: `1`

## Provisional members

- Donsker-Varadhan change-of-measure inequality
- Entropy method exponential moment bound
- Finite-hypothesis PAC-Bayes inequality
- General posterior PAC-Bayes bound
- High-probability PAC-Bayes-kl bound

## Prerequisite milestones

- [Information divergence and exponential tilting](information-divergence-and-exponential-tilting.md)
- [Moment-generating functions and Chernoff bounds](moment-generating-functions-and-chernoff-bounds.md)
- [Product-space entropy-method concentration](product-space-entropy-method-concentration.md)

## Mathlib mapping

- Status: `partial`
- Primary file: `Mathlib/InformationTheory/KullbackLeibler/Basic.lean`

### Declarations

- `InformationTheory.klDiv`
- `InformationTheory.klDiv_compProd_eq_add`
- `Measure.tilted`
- `ProbabilityTheory.cgf`

### Notes

KL divergence, exponential tilting, and CGFs exist. The Donsker-Varadhan variational concentration adapter and PAC-Bayes inequalities are absent.

## Source references

- `COVERAGE.md` — Sampling and Empirical Processes: PAC-Bayes/information method row
- `sources/RepositoryScope.md` — Included canonical families and reference set
