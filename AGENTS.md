# Agent instructions

Vial is a lightweight web framework for Blood applications, organized as a multi-package workspace so
each package stays minimal in dependencies and capabilities.

It uses the Blood programming language. If you don't have it, you can set it up
by following these instructions: https://github.com/anomalyco/blood and read its skill.

## Workspace structure

`workspace.blood` groups the library packages and pins the Blood toolchain:

- `web/` (`vial.web`, deps: `http`):
  - `assets.blood`: Vite manifest and dev-server tags, `shareable service Assets`
  - `inertia.blood`: Inertia v3 HTML/JSON rendering, version `409`, and `inertia_redirect`
  - `files.blood`: `shareable service WebFiles`, safe static file serving (`serve_file`) with immutable cache on hashed assets, and RFC 5987 `content_disposition`
  - `middleware.blood`: `clean_path_redirect`, `check_origin_if_present`, `check_same_origin`, `check_configured_origin`, `is_json_content_type`, `apply_default_headers`
  - `errors.blood`: `Refusal`/`RefusalKind` (`refusal_json`, `refusal_text`) and `problem_json`
  - `env.blood`: `InvalidSetting`, `env_host`, `env_port`, `env_bool`, `env_required`
  - `server.blood`: `ServerOptions`, `server_config`, `worker_config`, `run_server_with_hub`, `run_server`
- `auth/` (`vial.auth`, deps: `http`):
  - `passwords.blood`: Argon2id `hash_password`/`password_matches`, SHA-256 `hash_token`, `random_hex`
  - `attempts.blood`: `shareable service Attempts` and `Attempts.InMemory` brute-force throttle
  - `http.blood`: `bearer_token`, `cookie`, `format_session_cookie`
- `mcp/` (`vial.mcp`, deps: `std` only):
  - `mcp.blood`: stateless MCP JSON-RPC protocol (`2026-07-28` + legacy handshake), header checks, text/image tool content
- `sqlite/` (`vial.sqlite`, deps: `sql`, `sql.sqlite`):
  - `queue.blood`: single-writer `Database.Queue`, `serve()`, `Shared: sql.Db` adapter, and `enable_network_safe_mode()`

## Library rules

- Keep every package completely domain-free: no app-specific types, schemas, or business logic.
- Respect capability boundaries between packages: `vial.mcp` stays `std`-only (`caps: []`), `vial.web` and `vial.auth` never depend on `sql`, and `vial.sqlite` never depends on `http`.
- Never put a `fn main()` inside a library package: fetched packages with a `main` force capability grants on consumers (and host layers like `PoolTasks` are refused when fetched). Put any example binaries in a separate workspace member if needed later.
- Services used from worker-pool routes (`Assets`, `WebFiles`, `Attempts`, `Database`) must be `pub shareable service`.
- Run `blood pkg lock` whenever dependencies or the `toolchain` version in `workspace.blood` change.

## Blood

- It is pre-alpha: don't guess syntax or library APIs. Run `blood guide`, `blood guide std`,
  `blood guide list` or `blood show NAME`. Lookups only work while the package compiles.
- After edits run `just test`, and `just check` before finishing. Run Blood commands one at a time.

Never include real hostnames, domains or IPs in the repo; use example.com and
RFC 5737 addresses in docs and tests.
