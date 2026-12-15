# sharparam.github.io

## Development

This repo is a flake, so the environment to develop on the site can be done with the devshell: `nix develop`.
Direnv will also load it automatically (but it has to be trusted first with `direnv allow`).

```sh
nix develop
# In the devshell:
pnpm install
pnpm dev
```

`nix build` builds the site as a package into `./result/`, this is used by the CI for deployment.

For now, the flake pins a hardcoded hash of the pnpm dependencies (`pnpmDeps.hash` in `flake.nix`),
so after changing `pnpm-lock.yaml`, it needs to be manually updated by running a Nix build
and copying the correct hash from the error message.

## Commands

All commands are run from the root of the project, from a terminal:

| Command                | Action                                           |
| :--------------------- | :----------------------------------------------- |
| `pnpm install`         | Installs dependencies                            |
| `pnpm dev`             | Starts local dev server at `localhost:4321`      |
| `pnpm build`           | Build your production site to `./dist/`          |
| `pnpm preview`         | Preview your build locally, before deploying     |
| `pnpm astro ...`       | Run CLI commands like `astro add`, `astro check` |
| `pnpm astro -- --help` | Get help using the Astro CLI                     |
