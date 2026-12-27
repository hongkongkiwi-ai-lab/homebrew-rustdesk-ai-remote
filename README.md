![Homebrew  /  Moved · rd-mcp](.github/readme.svg)

# RustDesk AI Remote Homebrew Tap (retired)

**This tap is retired.** The [shared Homebrew tap](https://github.com/hongkongkiwi-ai-lab/homebrew-tap) now publishes [`rd-mcp`](https://github.com/hongkongkiwi-ai-lab/homebrew-tap/blob/main/Formula/rd-mcp.rb) for macOS and Linux.

## First installation

```sh
brew install hongkongkiwi-ai-lab/tap/rd-mcp
rd-mcp --version
```

## Moving from this tap

Check `brew info rd-mcp` first. Run the migration below only if your installed formula came from `hongkongkiwi-ai-lab/rustdesk-ai-remote`. Homebrew requires removing that copy before you can untap its source.

```sh
brew uninstall rd-mcp
brew untap hongkongkiwi-ai-lab/rustdesk-ai-remote
brew install hongkongkiwi-ai-lab/tap/rd-mcp
rd-mcp --version
```

If you only added the old tap, skip the uninstall step.

[Project documentation](https://github.com/hongkongkiwi-ai-lab/rustdesk-ai-remote) · [All formulas](https://github.com/hongkongkiwi-ai-lab/homebrew-tap#formulas)
