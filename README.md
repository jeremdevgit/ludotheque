<p align="center"><img src="captures/icone.png" width="112" alt=""></p>

<h1 align="center">Ludothèque</h1>

<p align="center"><b>All your games in one place on Mac: Steam, Epic, GOG, Xbox, PlayStation, Nintendo, emulators and more.</b></p>

<p align="center"><img src="https://img.shields.io/badge/%F0%9F%8E%AE%20Music%20%26%20games-macOS-c2410c?style=flat-square" alt="Music & games"> <a href="https://github.com/jeremdevgit/ludotheque/releases"><img src="https://img.shields.io/github/v/release/jeremdevgit/ludotheque?include_prereleases&style=flat-square&label=version" alt="version"></a> <a href="LICENSE"><img src="https://img.shields.io/badge/license-GPL--3.0--or--later-555?style=flat-square" alt="GPL-3.0-or-later"></a></p>

<p align="center"><b>English</b> · <a href="README.fr.md">Français</a> · <a href="README.es.md">Español</a> · <a href="README.de.md">Deutsch</a> · <a href="README.it.md">Italiano</a> · <a href="README.pt.md">Português</a> · <a href="README.zh.md">简体中文</a> · <a href="README.ja.md">日本語</a></p>

<p align="center"><a href="https://github.com/jeremdevgit/ludotheque/releases/latest"><b>⬇ Download</b></a></p>

![The library](captures/en/bibliotheque.jpg)

A native launcher for Mac (SwiftUI, universal Apple Silicon + Intel) in the spirit of Playnite: every store, every emulator, one library.

## At a glance

| | |
|---|---|
| **Category** | 🎮 Music & games |
| **Platforms** | macOS |
| **Interface** | 8 languages (EN, FR, ES, DE, IT, PT, ZH, JA) |
| **Price** | Free, open source, no ads, no telemetry |
| **Status** | Stable |
| **License** | [GPL-3.0-or-later](LICENSE) |

## Features

- **30+ platforms**: Steam, Epic, GOG, Xbox / Microsoft, PlayStation, Nintendo, Battle.net, EA, Ubisoft Connect, Riot, itch.io, Amazon, Humble, App Store / Apple Arcade, Google Play Games, CrossOver / Wine, PlayCover, emulation…
- **Automatic detection** of installed games and a **platform manager** (⇧⌘P) to sign in or import Apple and Google data exports.
- **One cover per game**: duplicates are grouped with each platform's logo.
- **Filters and saved views**, game pages with status, rating, tags and notes, playtime, random pick, statistics, achievements (Steam, Xbox, PlayStation).
- **Emulators**: profiles for Ryujinx, Dolphin, Cemu, Azahar, melonDS, mGBA, PPSSPP, DuckStation, PCSX2, OpenEmu, RetroArch, with ROM import and covers.
- Full-screen **TV mode** with a gamepad (⇧⌘T).
- **Can my Mac run it?** Compares your Mac with system requirements, and suggests the best way to play Windows games (with anti-cheat detection).
- **Deals**: free games (GamerPower), wishlist with price alerts.

<p><img src="captures/en/accueil.png" alt="Home" width="49%"> <img src="captures/en/statistiques.png" alt="Statistics" width="49%"></p>

*Demo library of free and open-source games with generated covers.*

## Get started

Download the `.pkg` (recommended) or `.dmg` from the [latest release](https://github.com/jeremdevgit/ludotheque/releases/latest) — macOS 14 or later. The `.pkg` closes and replaces the previous version, keeping your library, settings and Keychain credentials. The app is not notarized: the first time, **right-click › Open**. Verify with `shasum -a 256 -c SHA256SUMS.txt --ignore-missing`.

## Privacy

| Data | Where it lives |
|---|---|
| Library, statuses, ratings, manual games, emulators | `~/Library/Application Support/Ludotheque/` |
| Platform credentials | macOS Keychain |
| Covers and logos | `~/Library/Caches/Ludotheque/` |

Only the platforms you connect and public metadata services are contacted (GOG GamesDB, PCGamingWiki, Steam, GOG, libretro thumbnails, Google's icon service). GOG, Epic and PlayStation sign-ins use the public client IDs of the official clients, as Heroic, Legendary and psn-api do. Automatic updates (Sparkle) only contact `github.com` (can be turned off in Options › General › Updates); every update is verified by an EdDSA signature before installation.

**Known limits**: GOG, Epic, PlayStation, Nintendo and Humble use unofficial APIs that may change; Apple and Google have no purchases API; performance verdicts are estimates.

## Build from source

```sh
# macOS 14+, Xcode or Command Line Tools (Swift 5.10+)
./scripts/build-app.sh       # → dist/ app, .dmg, .pkg and SHA256SUMS.txt
```

Optional `SIGN_IDENTITY`, `SIGN_INSTALLER_IDENTITY` and `NOTARY_PROFILE` produce signed, notarized installers. Texts live in `Resources/<language>.lproj/Localizable.strings`.

## License

GNU GPL v3 or later — see [LICENSE](LICENSE). Ludothèque is not affiliated with any platform mentioned; names and logos belong to their owners.

---

Found a vulnerability? Please report it privately (see [SECURITY.md](SECURITY.md)) rather than in a public issue.

## More free software by jeremdevgit

All free, open source and ad-free.

**🛠️ System & hardware** — [Boîte à outils](https://github.com/jeremdevgit/boite-a-outils) · [rJb](https://github.com/jeremdevgit/rjb) · [LJ Hub](https://github.com/jeremdevgit/lj-hub) · [Decklight](https://github.com/jeremdevgit/decklight)

**📒 Productivity & data** — [Carnet de notes](https://github.com/jeremdevgit/carnet-rust) · [JMeca](https://github.com/jeremdevgit/jmeca) · [Suite Libre](https://jeremdevgit.github.io/suite-libre/)

**🎮 Music & games** — [Pomme](https://github.com/jeremdevgit/pomme) · [AutoDex](https://github.com/jeremdevgit/autodex) · [Batailles de France](https://github.com/jeremdevgit/batailles-de-france)
