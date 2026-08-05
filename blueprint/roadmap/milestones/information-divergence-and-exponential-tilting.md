---
kind: roadmap
status: mapped
---

# Information divergence and exponential tilting

[Milestone index](README.md) · [Roadmap](../README.md) · [Coverage contract](../../coverage/README.md) · [Repository scope](../../sources/repository.md)

Mathlib's Kullback-Leibler divergence, chain rule, Radon-Nikodym likelihood ratios, and exponentially tilted measures used by entropy and information methods.

## Legacy cluster metadata

- Cluster kind: `definition`
- Legacy tier: `1`

## Provisional members

- Kullback-Leibler divergence
- Gibbs inequality
- KL chain rule for composition products
- Exponentially tilted measure
- Tilted MGF and CGF identities
- Variational change-of-measure prerequisites

## Prerequisite milestones

No coarse prerequisite milestone was recorded in the legacy graph.

## Mathlib mapping

- Status: `in-mathlib`
- Primary file: `Mathlib/InformationTheory/KullbackLeibler/Basic.lean`

### Declarations

- `InformationTheory.klDiv`
- `InformationTheory.klDiv_compProd_eq_add`
- `InformationTheory.klDiv_compProd_left`
- `Measure.tilted`
- `MeasureTheory.integral_tilted`

### Notes

KL divergence, its composition-product chain rule, exponential tilting, and tilted-integral identities exist. Entropy tensorization and concentration variational principles are not assembled.

## Source references

- `COVERAGE.md` — Product Spaces and Martingales and PAC-Bayes rows
- `Mathlib/InformationTheory/KullbackLeibler/Basic.lean` — KL divergence and Gibbs inequality
- `Mathlib/InformationTheory/KullbackLeibler/ChainRule.lean` — composition-product chain rule
