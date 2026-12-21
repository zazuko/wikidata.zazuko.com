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

From an up-to-date `main` branch, without any uncommitted change:

```sh
pnpm version patch # or: minor, major
git push --follow-tags
```

The first command updates the version in `package.json`, creates a commit and adds the matching Git tag, such as `v1.4.2`.
Once the tag is pushed, the CI builds the Docker image and publishes it with the `v1.4.2`, `v1.4`, `v1` and `latest` tags.
