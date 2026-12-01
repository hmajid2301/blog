# Agent notes

## Running locally

- Hugo site; tooling comes from the Nix devshell (`flake.nix`). If direnv isn't active, prefix
  commands with `nix develop -c` — a system `hugo` on PATH may be an older version than CI uses.
- Dev server: `task start_server` (`hugo server -D --buildFuture`, `http://localhost:1313`).
  Use `--port`/`-d /tmp/...` to avoid clobbering `public/`.
- Production build: `task build` (or `hugo -d /tmp/out`). CI fails on any `ERROR`/`deprecated`
  in the build log, so check `hugo --printPathWarnings` output for WARNs too.
- `task fonts` fetches the licensed MonoLisa font from a private repo; without access it falls
  back to a system monospace font (fine for local work).
- Browser checks: `playwright-cli` (configured by the devshell via `.playwright/cli.config.json`).
- Deploy: Forgejo Actions → Fly (`.forgejo/workflows/`); PR previews by adding the `preview` label.

## User preferences

- Do not add tests unless the user explicitly requests them.
- For slide work, keep changes focused on the requested slides and diagrams; do not add test infrastructure.
- Keep speaker notes succinct and easy to scan while presenting: short reminders and click cues,
  not scripts or dense paragraphs.
