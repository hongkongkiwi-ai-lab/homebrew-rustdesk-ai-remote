# homebrew-rustdesk-ai-remote

Homebrew tap for [hongkongkiwi-ai-lab/rustdesk-ai-remote](https://github.com/hongkongkiwi-ai-lab/rustdesk-ai-remote) (`rd-mcp` and `rd-mcp-devices`).

## Install

```bash
brew tap hongkongkiwi-ai-lab/rustdesk-ai-remote
brew install rd-mcp
```

Or install directly from `main`:

```bash
brew install --HEAD hongkongkiwi-ai-lab/rustdesk-ai-remote/rd-mcp
```

## Upgrade

```bash
brew update && brew upgrade rd-mcp
```

## Auto-update

`.github/workflows/auto-update.yml` automatically tracks new GitHub Releases of
`hongkongkiwi-ai-lab/rustdesk-ai-remote` (every 6 hours, plus immediately on release when
`HOMEBREW_TAP_TOKEN` is configured on the main repo), verifies checksums from `SHA256SUMS`,
and commits the updated `Formula/rd-mcp.rb`.
