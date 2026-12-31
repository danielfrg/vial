# Vial

A simple web framework for [Blood](https://blood-lang.org/) web applications.

Laravel-like structure with inertial support.

## Usage

Add Vial to your Blood app from Git:

```sh
blood pkg add github:danielfrg/vial --branch main
```

Or pin a release tag:

```sh
blood pkg add github:danielfrg/vial@v0.1.0
```

`blood pkg add` prints any `caps` and `Grant` entries required for transitive dependencies. Add them to your `package.blood` (or `workspace.blood`) and run `blood pkg lock`.

## Modules

| Namespace | Folder | What it provides |
|---|---|---|
| `vial.web` | `web/` | Vite manifest & dev assets (`Assets`), Inertia v3 rendering & redirects, static file serving (`WebFiles`, `serve_file`, `content_disposition`), origin/header/JSON middleware, structured error/problem responses, env setting parsers, and server/worker-pool config |
| `vial.auth` | `auth/` | Argon2id password hashing, SHA-256 token hashing, random hex tokens, in-memory brute-force attempt throttling (`Attempts`), bearer token extraction, and session cookie formatting |
| `vial.mcp` | `mcp/` | Stateless MCP JSON-RPC protocol (`2026-07-28` and legacy `initialize` handshake), header verification, and text/image tool responses |
| `vial.sqlite` | `sqlite/` | Single-writer SQLite channel queue (`Database.Queue`), `Shared: sql.Db` adapter for worker tasks, and network-filesystem-safe journal mode (`DELETE`) |

## Development

Dependencies are: [Blood](https://blood-lang.org/) and [just](https://just.systems).

```sh
just test
just check
```
