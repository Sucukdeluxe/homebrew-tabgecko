# Homebrew Tap for TabGecko

Official Homebrew Cask tap for **[TabGecko](https://tabgecko.com/go/github-homebrew)** on macOS (Apple Silicon, macOS 13 Ventura or newer).

## Install

```bash
brew install --cask sucukdeluxe/tabgecko/tabgecko
```

Or tap first:

```bash
brew tap sucukdeluxe/tabgecko
brew install --cask tabgecko
```

## Upgrade

```bash
brew upgrade --cask tabgecko
```

## Uninstall

```bash
brew uninstall --cask tabgecko
```

To also remove local application data and preferences:

```bash
brew uninstall --cask --zap tabgecko
```

## First Launch Note

The macOS build is not currently Apple-notarized. If macOS Gatekeeper blocks the first launch, allow it under **System Settings -> Privacy & Security** or run:

```bash
xattr -dr com.apple.quarantine /Applications/TabGecko.app
```

Browser kernels (Chromium and Firefox) are downloaded and verified inside TabGecko after launch. In TabGecko v0.7.36 on macOS (Apple Silicon) and Windows x64, Chromium 160.0.8195.45-r1 (Stable) is the default for new Chromium profiles alongside Chromium 161.0.8219.4-r1 (Beta), selectable older builds (159, 158, 156, 146), and Firefox 153.9.0-r22 (ESR). Includes a permanent Free plan (10 profiles, 452 MCP tools with ?toolset=core, no credit card).

## Links

- Website: https://tabgecko.com/go/github-homebrew
- Documentation: https://tabgecko.com/go/github-homebrew?to=docs
- Releases & SHA256SUMS: https://github.com/Sucukdeluxe/tabgecko-releases
- MCP Server & Bridge: https://github.com/Sucukdeluxe/tabgecko-mcp
- SDKs & OpenAPI: https://github.com/Sucukdeluxe/tabgecko-sdk
