# biome-plugin-relay

Relay-oriented Biome linter plugins based on ideas from [relayjs/eslint-plugin-relay](https://github.com/relayjs/eslint-plugin-relay).

## What this repo contains

- [plugins/relay/graphql-syntax.grit](plugins/relay/graphql-syntax.grit)
- [plugins/relay/graphql-naming.grit](plugins/relay/graphql-naming.grit)
- [plugins/relay/generated-typescript-types.grit](plugins/relay/generated-typescript-types.grit)
- [plugins/relay/function-required-argument.grit](plugins/relay/function-required-argument.grit)
- [plugins/relay/hook-required-argument.grit](plugins/relay/hook-required-argument.grit)
- [plugins/relay/no-future-added-value.grit](plugins/relay/no-future-added-value.grit)
- [plugins/relay/unused-fields.grit](plugins/relay/unused-fields.grit)
- [plugins/relay/must-colocate-fragment-spreads.grit](plugins/relay/must-colocate-fragment-spreads.grit)

These are Biome GritQL plugins and can be loaded directly from `biome.json`.

## Configure Biome

```json
{
  "linter": {
    "enabled": true
  },
  "plugins": [
    "./plugins/relay/graphql-syntax.grit",
    "./plugins/relay/graphql-naming.grit",
    "./plugins/relay/generated-typescript-types.grit",
    "./plugins/relay/function-required-argument.grit",
    "./plugins/relay/hook-required-argument.grit",
    "./plugins/relay/no-future-added-value.grit",
    "./plugins/relay/unused-fields.grit",
    "./plugins/relay/must-colocate-fragment-spreads.grit"
  ]
}
```

Then run:

```bash
biome lint .
```

## Coverage vs eslint-plugin-relay

- Implemented:

1. `function-required-argument`
2. `hook-required-argument`
3. `no-future-added-value`
4. `graphql-syntax`
5. `graphql-naming`
6. `generated-typescript-types`
7. `unused-fields`
8. `must-colocate-fragment-spreads`

## Parity notes

This repository now includes Biome plugin counterparts for all active rules in
`eslint-plugin-relay`. Because these rules are implemented with Grit patterns,
some checks are heuristic and intentionally conservative compared to ESLint's
full GraphQL AST and module-graph analysis.

- Most complete parity in this repo:

1. `function-required-argument`
2. `hook-required-argument`
3. `no-future-added-value`
4. `generated-typescript-types` (missing generic type argument checks)

- Heuristic parity (best effort in pure Grit patterns):

1. `graphql-syntax`
2. `graphql-naming`
3. `unused-fields`
4. `must-colocate-fragment-spreads`

See [plugins/relay/README.md](plugins/relay/README.md) for details.

## Publish and release

One-command flow:

```bash
pnpm run publish:script
```

Dry run flow:

```bash
pnpm run publish:dry-run
```

1. Validate the repo:

```bash
pnpm run lint
pnpm run pack:check
```

2. Update [CHANGELOG.md](CHANGELOG.md) with user-facing changes.

3. Bump version and push tags:

```bash
pnpm run release:patch
```

Use `release:minor` or `release:major` when needed.

4. Authenticate and publish:

```bash
npm login
pnpm run publish:public
```
