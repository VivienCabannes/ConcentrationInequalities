---
kind: roadmap
status: mapped
---

# Product-space entropy-method concentration

[Milestone index](README.md) · [Roadmap](../README.md) · [Coverage contract](../../coverage/README.md) · [Repository scope](../../sources/repository.md)

Independent-coordinate variance and entropy methods leading to Efron-Stein, tensorization, bounded-variance inequalities, and Bousquet/Talagrand product-space concentration.

## Legacy cluster metadata

- Cluster kind: `theorem`
- Legacy tier: `1`

## Provisional members

- Independent coordinate replacement coupling
- Efron-Stein variance inequality
- Entropy variational identity
- Entropy tensorization over product measures
- Exponential Efron-Stein inequality
- Bounded-variance concentration inequality
- Bousquet product-space inequality
- Talagrand convex-distance or product-space representative

## Prerequisite milestones

- [Elementary probability and moment inequalities](elementary-probability-and-moment-inequalities.md)
- [Product probability and independence](product-probability-and-independence.md)
- [Information divergence and exponential tilting](information-divergence-and-exponential-tilting.md)
- [Scalar Bernstein concentration](scalar-bernstein-concentration.md)

## Mathlib mapping

- Status: `partial`
- Primary file: `Mathlib/InformationTheory/KullbackLeibler/ChainRule.lean`

### Declarations

- `ProbabilityTheory.iIndepFun`
- `ProbabilityTheory.Kernel.compProd`
- `InformationTheory.klDiv`
- `InformationTheory.klDiv_compProd_eq_add`
- `Measure.tilted`

### Notes

Product measures, conditional distributions, KL divergence, its chain rule, and exponential tilting exist. Efron-Stein, entropy tensorization for concentration, and Bousquet/Talagrand assemblies are absent.

## Source references

- `ROADMAP.md` — Wave 2: Martingales, Product Spaces, and Metric Nets
- `COVERAGE.md` — Product Spaces and Martingales: Efron-Stein, entropy, and Bousquet/Talagrand rows
