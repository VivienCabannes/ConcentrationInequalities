# Concentration

Lean 4 formalizations of scalar, vector, and matrix concentration inequalities,
written as small Mathlib-oriented contributions.

The repository is intentionally starting from target specifications rather than
placeholder declarations. A target Markdown file may precede its Lean module;
every committed Lean theorem must build without `sorry`, `admit`, or new axioms.

## Build

```bash
lake update
lake exe cache get
lake build
```

The initial project pin is Mathlib/Lean `v4.32.2`. Re-audit the APIs named in a
target specification against the resolved `lake-manifest.json` before writing
its Lean statement.

See [COVERAGE.md](COVERAGE.md) for the canonical family checklist and
[ROADMAP.md](ROADMAP.md) for the dependency order. Completed target packets
live beside their Lean modules under `Concentration/`.

## License

Apache-2.0.
