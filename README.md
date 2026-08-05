# Concentration

Lean 4 formalizations of scalar, vector, and matrix concentration inequalities,
written as small Mathlib-oriented contributions.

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
uvx --from git+https://github.com/VivienCabannes/autoform-bot.git@ee753a3ecf1bfbdcef4a67cfb90dd89462679ffa \
  autoform check blueprint --lean-root .
uvx --from git+https://github.com/VivienCabannes/autoform-bot.git@ee753a3ecf1bfbdcef4a67cfb90dd89462679ffa \
  autoform-visualize blueprint
uvx --from git+https://github.com/VivienCabannes/autoform-bot.git@ee753a3ecf1bfbdcef4a67cfb90dd89462679ffa \
  autoform render blueprint --output site-src --lean-root . --require-declarations
uvx --from mkdocs==1.6.1 --with pymdown-extensions==10.21.3 \
  mkdocs build --strict
```

Completed target packets remain beside their Lean modules under
`Concentration/`. Pull requests build Lean, validate the DAG, reject unfinished
or unsafe declarations, and audit project axioms.

## License

Apache-2.0.
