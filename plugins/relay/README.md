# biome-plugin-relay

A Biome linter plugin pack inspired by [relayjs/eslint-plugin-relay](https://github.com/relayjs/eslint-plugin-relay), implemented using Biome GritQL plugins.

## Included rules

- `graphql-syntax`: warns for anonymous or malformed top-level GraphQL operation forms in `graphql` template literals.
- `graphql-naming`: warns when GraphQL operation/fragment naming should follow Relay naming conventions.
- `generated-typescript-types`: warns when core Relay hooks/functions are used without explicit generated TypeScript generic arguments.
- `function-required-argument`: warns when `readInlineData` is called without the required fragment ref argument.
- `hook-required-argument`: warns when Relay fragment hooks are called without the required fragment ref argument.
- `no-future-added-value`: warns when code explicitly references `"%future added value"`.
- `unused-fields`: warns on fragment templates that may contain fields unused by the local module.
- `must-colocate-fragment-spreads`: warns when fragment spreads should be colocated with direct module imports.

## Rule mapping status

- ✅ `relay/graphql-syntax` -> `plugins/relay/graphql-syntax.grit` (heuristic)
- ✅ `relay/graphql-naming` -> `plugins/relay/graphql-naming.grit` (heuristic)
- ✅ `relay/generated-typescript-types` -> `plugins/relay/generated-typescript-types.grit` (missing generic checks)
- ✅ `relay/function-required-argument` -> `plugins/relay/function-required-argument.grit`
- ✅ `relay/hook-required-argument` -> `plugins/relay/hook-required-argument.grit`
- ✅ `relay/no-future-added-value` -> `plugins/relay/no-future-added-value.grit`
- ✅ `relay/unused-fields` -> `plugins/relay/unused-fields.grit` (heuristic)
- ✅ `relay/must-colocate-fragment-spreads` -> `plugins/relay/must-colocate-fragment-spreads.grit` (heuristic)

## Use in biome.json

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

Run:

```bash
biome lint .
```
