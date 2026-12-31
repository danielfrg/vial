# Vial

A lightweight web framework for [Blood](https://blood-lang.org/) applications, split into small packages by capability so each app only pulls what it uses.

## Usage

Add only the packages your app needs from Git with `--path`:

```sh
blood pkg add github:danielfrg/vial@v0.1.0 --path web
blood pkg add github:danielfrg/vial@v0.1.0 --path auth
blood pkg add github:danielfrg/vial@v0.1.0 --path mcp
blood pkg add github:danielfrg/vial@v0.1.0 --path sqlite
```

`blood pkg add` prints any `caps` and `Grant` entries required for transitive dependencies. Add them to your `package.blood` (or `workspace.blood`) and run `blood pkg lock`.

## Packages

| Package | Path | Deps | What it provides |
|---|---|---|---|
| `vial.web` | `web/` | `http` | Vite manifest & dev assets (`Assets`), Inertia v3 rendering & redirects, static file serving (`WebFiles`, `serve_file`, `content_disposition`), origin/header/JSON middleware, structured error/problem responses, env setting parsers, and server/worker-pool config |
| `vial.auth` | `auth/` | `http` | Argon2id password hashing, SHA-256 token hashing, random hex tokens, in-memory brute-force attempt throttling (`Attempts`), bearer token extraction, and session cookie formatting |
| `vial.mcp` | `mcp/` | `std` only | Stateless MCP JSON-RPC protocol (`2026-07-28` and legacy `initialize` handshake), header verification, and text/image tool responses |
| `vial.sqlite` | `sqlite/` | `sql`, `sql.sqlite` | Single-writer SQLite channel queue (`Database.Queue`), `Shared: sql.Db` adapter for worker tasks, and network-filesystem-safe journal mode (`DELETE`) |

## Development

Dependencies are: [Blood](https://blood-lang.org/) and [just](https://just.systems).

```sh
just test
just check
```
