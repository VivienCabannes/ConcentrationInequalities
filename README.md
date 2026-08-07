# Concentration

Lean 4 formalizations of scalar, vector, and matrix concentration inequalities,
written as small Mathlib-oriented contributions.

**Blueprint:** [Browse the published formalization blueprint](https://viviencabannes.github.io/ConcentrationInequalities/).

Developed with [AutoformBot](https://github.com/facebookresearch/autoform-bot).

The repository is intentionally starting from target specifications rather than
placeholder declarations. A target Markdown file may precede its Lean module;
every committed Lean theorem must build without `sorry`, `admit`, or new axioms.

## Build

```bash
lake exe cache get
lake build
```

The project is pinned to Mathlib/Lean `v4.32.2`. Re-audit the APIs named in a
target specification against the resolved `lake-manifest.json` before writing
its Lean statement.

## Autoform blueprint

The committed [blueprint](blueprint/README.md) is the source of truth for the
roadmap, coverage contract, source map, and theorem dependency DAG. Validate
and render it with the repository-compatible Autoform revision:

```bash
uvx --from git+https://github.com/VivienCabannes/autoform-bot.git@fb8d540dc1dadc6c8d870d5897b2c38b5a2cc603 \
  autoform check blueprint --lean-root .
uvx --from git+https://github.com/VivienCabannes/autoform-bot.git@fb8d540dc1dadc6c8d870d5897b2c38b5a2cc603 \
  autoform-visualize blueprint
uvx --from git+https://github.com/VivienCabannes/autoform-bot.git@fb8d540dc1dadc6c8d870d5897b2c38b5a2cc603 \
  autoform render blueprint --output site-src --lean-root . --require-declarations
uvx --from mkdocs==1.6.1 --with pymdown-extensions==10.21.3 \
  mkdocs build --strict
```

Completed target packets remain beside their Lean modules under
`Concentration/`. Pull requests build Lean, validate the DAG, reject unfinished
or unsafe declarations, and audit project axioms. The rendered site adds
aggregate progress plus project-, chapter-, local-, and full-DAG maps.

## License

Apache-2.0.
