# workshop

The lint rules bottrall's repos share, and the upkeep that keeps their dependencies current.

| Part                                                                | What it is                                                                                    | How a repo gets it                       |
| ------------------------------------------------------------------- | --------------------------------------------------------------------------------------------- | ---------------------------------------- |
| [`packages/rubocop-bottrall/`](packages/rubocop-bottrall/README.md) | `rubocop-bottrall`: the shared RuboCop style and the `Bottrall/` cops                         | A gem, kept current by Renovate          |
| [`packages/oxlint-config/`](packages/oxlint-config/README.md)       | `@bottrall/oxlint-config`: shared oxlint configs, the `bottrall/` rules and a `tsconfig` base | An npm package, kept current by Renovate |
| [`default.json`](default.json) and [`upkeep/`](upkeep/README.md)    | Renovate's shared preset and runner, and the fixer that repairs and merges its red PRs        | `upkeep/scripts/onboard.sh`              |

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md). Changes to a rule follow [Changing workshop](AGENTS.md#changing-workshop).

## License

[MIT](LICENSE)
