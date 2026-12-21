# wikidata.zazuko.com

## Development

This project uses [pnpm](https://pnpm.io/), whose version is pinned in `package.json` and provided by [Corepack](https://github.com/nodejs/corepack).
Node.js does not ship Corepack anymore since version 25: install it with `npm install -g corepack` if needed.

```sh
corepack enable
pnpm install
pnpm start
```

## Release a new version

Describe your changes in a [changeset](https://github.com/changesets/changesets), choosing between `patch`, `minor` and `major`, and commit it with them:

```sh
pnpm changeset
```

Once it is on the `main` branch, a "Merge to release" pull request is opened, or updated.
Merging it creates the tag of the new version, such as `v1.4.2`.
The CI then builds the Docker image and publishes it with the `v1.4.2`, `v1.4`, `v1` and `latest` tags.
