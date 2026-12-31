# Vial

A simple web framework for [Blood](https://blood-lang.org/) web applications.

Laravel-like structure with Inertia support for JS frameworks.

## Usage

Add Vial to your Blood app from Git and point your agent to the source.

```sh
blood pkg add github:danielfrg/vial --branch main
```


## Modules

| Namespace | Folder | What it provides |
|---|---|---|
| `vial.web` | `web/` | Vite manifest & dev assets (`Assets`, `load_frontend`), Inertia v3 rendering & redirects, static file serving (`WebFiles`, `serve_file`, `serve_asset`, `content_disposition`), bounded in-memory log buffer (`Logs`), origin/header/JSON middleware, structured error/problem responses, env setting parsers, and server/worker-pool config |
| `vial.auth` | `auth/` | Argon2id password hashing, SHA-256 token hashing, random hex tokens, in-memory brute-force attempt throttling (`Attempts`), bearer token extraction, and session cookie formatting |
| `vial.sqlite` | `sqlite/` | Single-writer SQLite channel queue (`Database.Queue`), `Shared: sql.Db` adapter for worker tasks, and network-filesystem-safe journal mode (`DELETE`) |
| `vial.mcp` | `mcp/` | Stateless MCP JSON-RPC protocol (`2026-07-28` and legacy `initialize` handshake), header verification, and text/image tool responses |
