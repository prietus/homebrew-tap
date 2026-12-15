# prietus/homebrew-tap

Homebrew tap for [BorgMac](https://github.com/prietus/borgmac), a native macOS client for [Borg](https://www.borgbackup.org/) backup repositories (BorgBase, BorgBox, SSH and local).

## Install

```sh
brew install --cask prietus/tap/borgmac
```

That puts `BorgMac.app` in `/Applications`. The build is signed with a Developer ID and notarized by Apple, so it opens without Gatekeeper prompts.

BorgMac drives the `borg` command line tool, which you install separately. The cask does not declare it as a dependency because the two formulae that provide it conflict with each other, so pick one:

```sh
brew install borgbackup         # standard
brew install borgbackup-fuse    # same, plus FUSE support for mounting archives
```

## Upgrade

```sh
brew upgrade --cask borgmac
```

## Uninstall

```sh
brew uninstall --cask borgmac          # app only
brew uninstall --cask --zap borgmac    # app + local data, caches, logs and scheduled-backup agents
```

Scheduled backups are launchd agents that point at `/Applications/BorgMac.app`. Turn schedules off inside the app before a plain uninstall, or use `--zap`.

## mopytui

[mopytui](https://github.com/prietus/mopytui) is a terminal client for Mopidy with cover art, Tidal, lyrics and listening stats. It is a formula (macOS on Apple Silicon, Linux x86_64):

```sh
brew install prietus/tap/mopytui
brew upgrade mopytui
```

## Requirements

macOS 14 (Sonoma) or newer.

---

# irkt

[irkt](https://github.com/prietus/irkt) is a terminal IRC client (IRCv3, SASL, inline images).

```sh
brew install --cask prietus/tap/irkt
brew upgrade --cask irkt
brew uninstall --cask --zap irkt   # also removes ~/Library/Application Support/irkt (config with credentials)
```

Apple Silicon only. The binary is signed with a Developer ID and notarized. Each irkt release updates this cask automatically.

---

# YggApp

[YggApp](https://github.com/prietus/yggapp) is a menu bar client for the [Yggdrasil](https://yggdrasil-network.github.io/) mesh network: it gives your Mac a `200::/7` address and resolves `.ygg` names, alongside your normal internet.

```sh
brew install --cask prietus/tap/yggapp
brew upgrade --cask yggapp
brew uninstall --cask --zap yggapp   # also removes its settings and saved peers
```

macOS 14 (Sonoma) or newer, Apple Silicon or Intel. Signed with a Developer ID and notarized. On first launch macOS asks you to allow its network extension in System Settings → General → Login Items & Extensions. To remove the extension completely, move YggApp to the Trash from Finder before uninstalling. Each YggApp release updates this cask automatically.

---

# SoulseekProto

[SoulseekProto](https://github.com/prietus/SoulseekProto) is a native Soulseek client for macOS.

```sh
brew install --cask prietus/tap/soulseekproto
brew upgrade --cask soulseekproto
brew uninstall --cask --zap soulseekproto   # also removes its settings, chats and transfer history, not your music
```

macOS 14 (Sonoma) or newer, Apple Silicon or Intel. Signed with a Developer ID and notarized.
