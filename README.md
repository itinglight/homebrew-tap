# MousePlus Homebrew Tap

MousePlus for macOS (14 Sonoma or newer, Apple Silicon and Intel).

## Install / 安装

```sh
brew tap itinglight/tap
brew install --cask itinglight/tap/mouseplus
```

在要求第三方 Cask 信任确认的 Homebrew 版本上，请先查看本仓库的 Cask 配方及其公开下载链接，再按 Homebrew 提示决定是否信任该 Cask。

## Update / 更新

```sh
brew update
brew upgrade --cask --greedy itinglight/tap/mouseplus
```

MousePlus also supports updates from its own settings. The `--greedy` option includes apps that have their own update mechanism.

## Release security / 发行安全

The current 0.0.9 Universal DMG is distributed by the author from the public [MousePlus release](https://github.com/itinglight/app-releases/releases/tag/mouseplus-v0.0.9). It is signed with Apple Development, but not notarized by Apple. macOS Gatekeeper may reject the app; do not disable system security protections. This is an author-maintained third-party tap, not the official Homebrew Cask repository.

## Maintainers / 维护

For each new stable release in `itinglight/app-releases`:
1. Download the published MousePlus DMG and independently verify its SHA-256 and signing identity.
2. Update `version` and `sha256` in `Casks/mouseplus.rb`; keep the URL version interpolation unchanged.
3. Recheck the minimum macOS version, release security note and bundle contents.
4. Run `brew audit --cask itinglight/tap/mouseplus`, `brew livecheck --cask itinglight/tap/mouseplus`, and `brew fetch --cask itinglight/tap/mouseplus` against the updated recipe before publishing.

Only package metadata is maintained here. Application binaries are served from GitHub Releases.
