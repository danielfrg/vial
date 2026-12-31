# Agent instructions

Vial is a simpe web framework for Blood applications, shipped as a single Blood package (`vial`)
organized into focused module folders such as: `web/`, `auth/`, `mcp/`, `sqlite/`.

It uses the Blood programming language. If you don't have it, you can set it up
by following these instructions: https://github.com/anomalyco/blood and read its skill.

## Package structure

`package.blood` defines the single `vial` library package and pins the Blood toolchain:

- `web/` (`vial.web`):
  - `assets.blood`: Vite manifest and dev-server tags, `load_frontend` (with optional `url_prefix`), `shareable service Assets`
  - `inertia.blood`: Inertia v3 HTML/JSON rendering (`DocumentOptions`, `EmptyProps`, `color_scheme_head_script`), version `409`, and `inertia_redirect`
  - `files.blood`: `shareable service WebFiles`, safe static file serving (`serve_file`, `serve_asset`) with immutable cache on hashed assets, and RFC 5987 `content_disposition`
  - `logs.blood`: `LogLine` (`seq`, `time`, `level`, `text`), `shareable service Logs` (`add`, `warn`, `error`, `list`, `list_since`, `clear`), bounded in-memory log buffers (`Logs.InMemory`, `Logs.Bounded`) that mirror to stderr
  - `middleware.blood`: `clean_path_redirect`, `check_origin_if_present`, `check_same_origin`, `check_configured_origin`, `is_json_content_type`, `apply_default_headers`, `apply_security_headers`, `layer Guard`
  - `mcp.blood`: `mcp_headers`, `mcp_response` HTTP bridge helpers for `vial.mcp`
  - `errors.blood`: `Refusal`/`RefusalKind` (`refusal_json`, `refusal_text`) and `problem_json`
  - `env.blood`: `InvalidSetting`, `parse_host`, `parse_port`, `parse_bool`, `env_host`, `env_port`, `env_bool`, `env_optional`, `env_required`
  - `server.blood`: `ServerOptions`, `server_config`, `worker_config`, `linear struct Bound`, `with_server`, `serve`, `run_server_with_hub`, `run_server`
- `auth/` (`vial.auth`):
  - `passwords.blood`: Argon2id `hash_password`/`password_matches`, SHA-256 `hash_token`, `random_hex`
  - `attempts.blood`: `shareable service Attempts` and `Attempts.InMemory` brute-force throttle
  - `http.blood`: `bearer_token`, `cookie`, `format_session_cookie`
- `mcp/` (`vial.mcp`):
  - `mcp.blood`: stateless MCP JSON-RPC protocol (`2026-07-28` + legacy handshake), header constants/checks, `ToolEntry`, `encode_tools`, `EMPTY_SCHEMA`, text/image tool content
- `sqlite/` (`vial.sqlite`):
  - `queue.blood`: single-writer `Database.Queue` with queued transactions (`begin`/`commit`/`rollback`), `serve()`, `Shared: sql.Db` adapter, and `enable_network_safe_mode()`

## Library rules

- Keep every module completely domain-free: no app-specific types, schemas, or business logic.
- Keep module folders cleanly separated: `mcp/` uses only `std`, `web/` and `auth/` don't touch `sql`, and `sqlite/` doesn't touch `http`.
- Services used from worker-pool routes (`Assets`, `WebFiles`, `Logs`, `Attempts`, `Database`) must be `pub shareable service`.
- Run `blood pkg lock` whenever dependencies or the `toolchain` version in `package.blood` change.

## Blood

- It is pre-alpha: don't guess syntax or library APIs. Run `blood guide`, `blood guide std`,
  `blood guide list` or `blood show NAME`. Lookups only work while the package compiles.
- After edits run `just test`, and `just check` before finishing. Run Blood commands one at a time.

Never include real hostnames, domains or IPs in the repo; use example.com and
RFC 5737 addresses in docs and tests.
