# homebrew-venky

Official Homebrew tap for [VENKY Code](https://github.com/vv3607527-creator/venky-code).

## Install

Tap the repository once (optional when passing the full name below):

```sh
brew tap vv3607527-creator/homebrew-venky
```

### macOS (12+, Apple silicon or Intel)

```sh
brew install --cask vv3607527-creator/homebrew-venky/venky
```

- Installs `VENKY Code.app` from `VENKY-macOS-arm64.dmg` or `VENKY-macOS-x64.dmg`.
- Sets `auto_updates true` so `brew upgrade` defers to VENKY Code's built-in updater unless you pass `--greedy`.
- Uninstall app data under `~/Library` (`ai.venky.desktop`) with `brew uninstall --zap --cask venky`. Projects and `~/VENKY Code Chats` are never touched.

### Linux (x86_64 or aarch64)

```sh
brew install vv3607527-creator/homebrew-venky/venky
```

- Installs `VENKY-Linux-x86_64.AppImage` or `VENKY-Linux-aarch64.AppImage` as `venky`.
- AppImages may require FUSE 2 (`libfuse2`). If FUSE is unavailable, run `APPIMAGE_EXTRACT_AND_RUN=1 venky`.

### Terminal installer (pending npm publication)

Once the `venky-code` npm package is published, you will also be able to install any desktop build with `npx venky-code` (`--dry-run` downloads and verifies only).

## Preview / unsigned builds & checksums

- Preview macOS builds carry an ad-hoc signature rather than a notarized Apple Developer ID signature. This cask includes no preflight/postflight scripts and does not strip the quarantine attribute; if Gatekeeper refuses to open a preview build (**Open Anyway** in **System Settings → Privacy & Security** does not always clear ad-hoc builds), run `xattr -dr com.apple.quarantine "/Applications/VENKY Code.app"` once.
- `Casks/venky.rb` and `Formula/venky.rb` pin the real SHA-256 digests from each GitHub Release's `.sha256` sidecars on `vv3607527-creator/venky-code`. `.github/workflows/update.yml` runs every 3 hours (and on `workflow_dispatch` / `venky-release` dispatch) to keep the tap updated automatically.

## Credits

This is a fork of PandaCode ([https://github.com/aicodeking/pandacode](https://github.com/aicodeking/pandacode)).
