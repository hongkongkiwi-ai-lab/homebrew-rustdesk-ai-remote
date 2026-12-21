# Homebrew Tap for RustDesk AI Remote (`rd-mcp`)

[![Auto-Update Formula](https://github.com/hongkongkiwi-ai-lab/homebrew-rustdesk-ai-remote/actions/workflows/auto-update.yml/badge.svg)](https://github.com/hongkongkiwi-ai-lab/homebrew-rustdesk-ai-remote/actions/workflows/auto-update.yml)
[![Formula CI](https://github.com/hongkongkiwi-ai-lab/homebrew-rustdesk-ai-remote/actions/workflows/test-formula.yml/badge.svg)](https://github.com/hongkongkiwi-ai-lab/homebrew-rustdesk-ai-remote/actions/workflows/test-formula.yml)
[![License: AGPL-3.0-only](https://img.shields.io/badge/license-AGPL--3.0--only-green.svg)](https://github.com/hongkongkiwi-ai-lab/rustdesk-ai-remote/blob/main/LICENSE)

Official Homebrew tap for [`hongkongkiwi-ai-lab/rustdesk-ai-remote`](https://github.com/hongkongkiwi-ai-lab/rustdesk-ai-remote) — a native Rust MCP server (`rd-mcp`) and encrypted device manager (`rd-mcp-devices`) for autonomous AI remote desktop control over RustDesk.

---

## Installation

```bash
brew tap hongkongkiwi-ai-lab/rustdesk-ai-remote
brew install rd-mcp
```

Or in a single command:

```bash
brew install hongkongkiwi-ai-lab/rustdesk-ai-remote/rd-mcp
```

Install the latest commit directly from `main`:

```bash
brew install --HEAD hongkongkiwi-ai-lab/rustdesk-ai-remote/rd-mcp
```

### Upgrade & Uninstall

```bash
brew update && brew upgrade rd-mcp
brew uninstall rd-mcp
```

---

## Supported Platforms

| Platform | Binaries Installed | Notes |
|---|---|---|
| macOS Apple Silicon (`aarch64-apple-darwin`) | `rd-mcp`, `rd-mcp-devices` | Pair with Apple Containers (`docker/apple-container.sh`) or Docker (`ghcr.io/hongkongkiwi-ai-lab/rustdesk-ai-remote:latest`) for Linux `headless-client` |
| macOS Intel (`x86_64-apple-darwin`) | `rd-mcp`, `rd-mcp-devices` | Pair with Docker for Linux `headless-client` |
| Linux ARM64 (`aarch64-unknown-linux-gnu`) | `rd-mcp`, `rd-mcp-devices`, `headless-client` | Full standalone bundle |
| Linux x86_64 (`x86_64-unknown-linux-gnu`) | `rd-mcp`, `rd-mcp-devices`, `headless-client` | Full standalone bundle |

---

## Quick Usage After Install

```bash
# Verify installation
rd-mcp --version
rd-mcp --doctor

# Add remote targets (passwords encrypted at rest with XChaCha20-Poly1305)
rd-mcp-devices

# Print MCP host config snippet (stdio or Streamable HTTP)
rd-mcp --mcp-config
rd-mcp --mcp-config --mcp-http --listen 127.0.0.1:8090

# Start REST API + Streamable HTTP MCP (/mcp)
export RDAI_TOKEN="$(openssl rand -hex 32)"
rd-mcp --http --mcp-http --listen 127.0.0.1:8090
```

---

## Automatic Release Updates

This tap stays automatically synchronized with releases from [`hongkongkiwi-ai-lab/rustdesk-ai-remote`](https://github.com/hongkongkiwi-ai-lab/rustdesk-ai-remote):

```
Tag vX.Y.Z pushed to hongkongkiwi-ai-lab/rustdesk-ai-remote
   │
   ▼
rd-mcp-release.yml builds Linux (amd64/arm64) + macOS (arm64/x86_64) tarballs
   ├── Publishes tarballs + SHA256SUMS to GitHub Releases
   ├── Publishes multi-arch OCI image to GHCR
   └── Sends `repository_dispatch` (event_type: release-published) to this tap
          │  (plus 6-hour scheduled fallback check in auto-update.yml)
          ▼
scripts/update-formula.rb
   ├── Fetches release metadata + SHA256SUMS
   ├── Renders Formula/rd-mcp.rb for all 4 OS/arch targets
   ├── Verifies Ruby syntax (`ruby -c`)
   └── Commits & pushes to `main` (verified by test-formula.yml)
```

### Workflows in This Tap

| Workflow | Trigger | Purpose |
|---|---|---|
| [`.github/workflows/auto-update.yml`](.github/workflows/auto-update.yml) | `repository_dispatch` (`release-published`), every 6 hours, or manual `workflow_dispatch` | Updates [`Formula/rd-mcp.rb`](Formula/rd-mcp.rb) from the latest (or specified) release's `SHA256SUMS` and commits automatically |
| [`.github/workflows/test-formula.yml`](.github/workflows/test-formula.yml) | Push / PR to `Formula/**` or `scripts/**` | Validates Ruby syntax, runs `brew style` & `brew audit` on macOS and Linux, and checks the updater script |

### Instant vs. Scheduled Sync

- **Zero-config (already active):** `auto-update.yml` polls every 6 hours using GitHub's built-in `GITHUB_TOKEN`.
- **Instant on release (optional):** Add a fine-grained PAT with `contents: write` on `hongkongkiwi-ai-lab/homebrew-rustdesk-ai-remote` as repository secret `HOMEBREW_TAP_TOKEN` in `hongkongkiwi-ai-lab/rustdesk-ai-remote` so releases trigger `repository_dispatch` immediately.
- **Manual sync:** Run the **Auto-update Formula** workflow from the Actions tab (optionally passing a specific tag like `v0.2.0`), or locally:
  ```bash
  ruby scripts/update-formula.rb v0.2.0
  ```

---

## License

Same license as [`rustdesk-ai-remote`](https://github.com/hongkongkiwi-ai-lab/rustdesk-ai-remote): **AGPL-3.0-only**.
