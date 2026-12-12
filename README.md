# AGL Core

The plugins that make up AGL's default chat, published as a bundle so they can be updated without a new AGL release:

- **Session manager** (`agl.session-manager`): `/new`, `/resume`, `/session`, `/model`, `/fork`, `/tree` and related commands.
- **Plugin manager** (`agl.plugin-manager`): the `/plugins` screen.

Both are already built into AGL, so `agent` works offline with no install. Installing this bundle overrides the built-in copies:

```sh
agent install github:jainambhavasar/agl-core
```

`agent update` fetches newer releases. Removing the bundle (`agent remove agl.core` or Ctrl+D in `/plugins`) falls back to the built-in copies.

## Build

The source lives in the AGL repository under `plugins/`. With an AGL checkout at `../agl` (or `make AGL=/path/to/agl`), `make` builds AGL and packs `agl-core.bundle`. Publish it as a release asset:

```sh
gh release create v0.1.0 agl-core.bundle
```
