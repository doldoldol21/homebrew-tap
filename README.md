# doldoldol21/homebrew-tap

Homebrew tap for [Dot Buddy](https://github.com/dot-buddy/dot-buddy), a pixel desktop pet for macOS 13+, and [pipden](https://github.com/dot-buddy/pipden), a small macOS terminal (macOS 15+, Apple silicon).

```sh
brew install --cask doldoldol21/tap/dot-buddy
brew install --cask doldoldol21/tap/pipden
```

Prefer no Gatekeeper prompt at all? The one-line installers download the same signed releases with curl, which macOS doesn't quarantine:

```sh
curl -fsSL https://raw.githubusercontent.com/dot-buddy/dot-buddy/main/install.sh | bash
curl -fsSL https://raw.githubusercontent.com/dot-buddy/pipden/main/install.sh | bash
```

Homebrew can take over an app installed that way:

```sh
brew install --cask --adopt --appdir=~/Applications doldoldol21/tap/pipden
```

## First launch

The apps are not notarized (Dot Buddy is ad-hoc signed, pipden is signed with its own certificate). Homebrew keeps the macOS quarantine flag on, so Gatekeeper blocks the first launch.
Open the app once, then go to System Settings > Privacy & Security and click "Open Anyway".

## Updates

Both apps update themselves (daily check, Ed25519 signature verified). `brew upgrade` works too.

## Remove

```sh
brew uninstall --cask --zap doldoldol21/tap/dot-buddy   # --zap also deletes app data and preferences
brew uninstall --cask --zap doldoldol21/tap/pipden
```
