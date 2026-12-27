# dadada98hu/homebrew-tap

Official Homebrew Cask tap for small, zero-dependency, MIT-licensed macOS utilities maintained by [@dadada98hu](https://github.com/dadada98hu).

## Quick Install

```bash
brew install --cask dadada98hu/tap/edge-pad
```

Or add the tap once and install any cask by short name:

```bash
brew tap dadada98hu/tap
brew install --cask edge-pad
```

## Available Casks & Formulae

| Name | Type | Version | Description | Platform | Source |
| :--- | :---: | :---: | :--- | :--- | :--- |
| **`edge-pad`** | Cask | `v1.2.3` | Slide Mac trackpad edges for brightness, volume, and scroll with a notch-aware pill HUD and live contact visualizer (Swift 6, 8 languages, 0 deps) | macOS 15+ · Apple silicon | [`dadada98hu/edge-pad`](https://github.com/dadada98hu/edge-pad) |

*(CLI formulae will appear here as additional open-source macOS tools ship.)*

## Upgrade & Uninstall

```bash
# Upgrade installed casks
brew upgrade --cask dadada98hu/tap/edge-pad

# Uninstall and remove preference files
brew uninstall --cask --zap edge-pad
```

## Ad-hoc Signing & SHA-256 Verification

All prebuilt open-source macOS binaries distributed via this tap are **ad-hoc signed** (no personal Apple Developer ID embedded), packaged without macOS `__MACOSX` archive metadata (`v1.2.3+`), and verified against the SHA-256 checksum pinned in each Cask file.

If macOS Gatekeeper blocks first launch, clear the quarantine attribute once:

```bash
xattr -dr com.apple.quarantine /Applications/EdgePad.app
```

Prefer to compile locally? Every upstream repository supports one-command local builds with zero paid Apple Developer account.

## Local Cask Audit (Maintainers)

```bash
brew style Casks/edge-pad.rb
brew audit --cask --online dadada98hu/tap/edge-pad
```

## License

Cask definitions in this tap are licensed under [MIT](LICENSE).
