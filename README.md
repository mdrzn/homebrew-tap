# <a href="https://github.com/mdrzn/homebrew-tap/releases"><img align="right" height="20" src="https://shieldcn.dev/github/downloads-all/mdrzn/homebrew-tap.svg?split=true&amp;label=downloads" alt="Release downloads"></a> <a href="README.it.md" title="Italiano"><img align="right" width="22" height="22" src="https://github.githubassets.com/images/icons/emoji/unicode/1f1ee-1f1f9.png?v8" alt="IT"></a><a href="README.md" title="English"><img align="right" width="22" height="22" src="https://github.githubassets.com/images/icons/emoji/unicode/1f1ec-1f1e7.png?v8" alt="EN"></a>&nbsp; mdrzn's Homebrew tap

```sh
brew tap mdrzn/tap && brew trust mdrzn/tap                 # once: Homebrew asks you to trust third-party taps
brew install --cask --no-quarantine mdrzn/tap/menustats     # menu bar system monitor
brew install --cask --no-quarantine mdrzn/tap/cursortrail   # cursor trail
brew install --cask --no-quarantine mdrzn/tap/screenshot-uploader   # screenshots → remote Claude Code or Codex
```

The apps are open source but not notarized by Apple: `--no-quarantine` avoids the first-launch Gatekeeper block. Without it, allow the app once in *System Settings → Privacy & Security → Open Anyway*.

- [MenuStats](https://github.com/mdrzn/menustats)
- [CursorTrail](https://github.com/mdrzn/cursor-trail)
- [macOS Screenshot Uploader](https://github.com/mdrzn/macos-screenshot-uploader)
