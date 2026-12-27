# workshop

The lint rules bottrall's repos share, and the upkeep that keeps their dependencies current.

| Part                                                                | What it is                                                                                    | How a repo gets it                       |
| ------------------------------------------------------------------- | --------------------------------------------------------------------------------------------- | ---------------------------------------- |
| [`packages/rubocop-bottrall/`](packages/rubocop-bottrall/README.md) | `rubocop-bottrall`: the shared RuboCop style and the `Bottrall/` cops                         | A gem, kept current by Renovate          |
| [`packages/oxlint-config/`](packages/oxlint-config/README.md)       | `@bottrall/oxlint-config`: shared oxlint configs, the `bottrall/` rules and a `tsconfig` base | An npm package, kept current by Renovate |
| [`default.json`](default.json) and [`upkeep/`](upkeep/README.md)    | Renovate's shared preset and runner, and the fixer that repairs and merges its red PRs        | `upkeep/scripts/onboard.sh`              |

## New repos

Start from a repo that already works: [bearings](https://github.com/bottrall/bearings) for a gem, sterling for a web app. Copy its setup, not its product, and its GitHub settings with `gh api`. Some steps need a person:

- **Renovate:** run `upkeep/scripts/onboard.sh <name>` on the MacBook, which holds the App's credentials.
- **A published package:** before the first release, add a pending trusted publisher on its registry, for workflow `release.yml` and environment `release`.
- **A web app:** before the first deploy, create `~/.config/<name>/production.env` on the machine that deploys, the `SENTRY_AUTH_TOKEN` repository secret, and `/srv/<name>` on the server, owned by user and group 1000.

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md). Changes to a rule follow [Changing workshop](AGENTS.md#changing-workshop).

## License

[MIT](LICENSE)
