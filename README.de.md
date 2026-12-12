<p align="center"><img src="captures/icone.png" width="112" alt=""></p>

<h1 align="center">Ludothèque</h1>

<p align="center"><b>Alle Spiele an einem Ort auf dem Mac: Steam, Epic, GOG, Xbox, PlayStation, Nintendo, Emulatoren und mehr.</b></p>

<p align="center"><img src="https://img.shields.io/badge/%F0%9F%8E%AE%20Music%20%26%20games-macOS-c2410c?style=flat-square" alt="Musik & Spiele"> <a href="https://github.com/jeremdevgit/ludotheque/releases"><img src="https://img.shields.io/github/v/release/jeremdevgit/ludotheque?include_prereleases&style=flat-square&label=version" alt="version"></a> <a href="LICENSE"><img src="https://img.shields.io/badge/license-GPL--3.0--or--later-555?style=flat-square" alt="GPL-3.0-or-later"></a></p>

<p align="center"><a href="README.md">English</a> · <a href="README.fr.md">Français</a> · <a href="README.es.md">Español</a> · <b>Deutsch</b> · <a href="README.it.md">Italiano</a> · <a href="README.pt.md">Português</a> · <a href="README.zh.md">简体中文</a> · <a href="README.ja.md">日本語</a></p>

<p align="center"><a href="https://github.com/jeremdevgit/ludotheque/releases/latest"><b>⬇ Herunterladen</b></a></p>

![Die Bibliothek](captures/en/bibliotheque.jpg)

Ein nativer Launcher für den Mac (SwiftUI, universal Apple Silicon + Intel) im Geist von Playnite: alle Stores, alle Emulatoren, eine Bibliothek.

## Auf einen Blick

| | |
|---|---|
| **Kategorie** | 🎮 Musik & Spiele |
| **Plattformen** | macOS |
| **Oberfläche** | 8 Sprachen (EN, FR, ES, DE, IT, PT, ZH, JA) |
| **Preis** | Kostenlos, quelloffen, ohne Werbung und Telemetrie |
| **Status** | Stabil |
| **Lizenz** | [GPL-3.0-or-later](LICENSE) |

## Funktionen

- **Über 30 Plattformen**: Steam, Epic, GOG, Xbox / Microsoft, PlayStation, Nintendo, Battle.net, EA, Ubisoft Connect, Riot, itch.io, Amazon, Humble, App Store / Apple Arcade, Google Play Games, CrossOver / Wine, PlayCover, Emulation …
- **Automatische Erkennung** installierter Spiele und ein **Plattform-Manager** (⇧⌘P) zum Anmelden oder Importieren der Datenexporte von Apple und Google.
- **Ein Cover pro Spiel**: Duplikate werden mit dem Logo jeder Plattform gruppiert.
- **Filter und gespeicherte Ansichten**, Spielseiten mit Status, Bewertung, Tags und Notizen, Spielzeit, Zufallsspiel, Statistiken, Erfolge (Steam, Xbox, PlayStation).
- **Emulatoren**: Profile für Ryujinx, Dolphin, Cemu, Azahar, melonDS, mGBA, PPSSPP, DuckStation, PCSX2, OpenEmu, RetroArch, mit ROM-Import und Covern.
- **TV-Modus** im Vollbild mit Gamepad (⇧⌘T).
- **Läuft das auf meinem Mac?** Vergleicht deinen Mac mit den Systemanforderungen und schlägt den besten Weg für Windows-Spiele vor (mit Anti-Cheat-Erkennung).
- **Angebote**: Gratisspiele (GamerPower), Wunschliste mit Preisalarm.

<p><img src="captures/en/accueil.png" alt="Start" width="49%"> <img src="captures/en/statistiques.png" alt="Statistiken" width="49%"></p>

*Demo-Bibliothek mit freien Open-Source-Spielen und generierten Covern.*

## Loslegen

Lade das `.pkg` (empfohlen) oder `.dmg` aus der [neuesten Version](https://github.com/jeremdevgit/ludotheque/releases/latest) – macOS 14 oder neuer. Das `.pkg` schließt und ersetzt die vorherige Version; Bibliothek, Einstellungen und Schlüsselbund-Zugangsdaten bleiben erhalten. Die App ist nicht notarisiert: beim ersten Mal **Rechtsklick › Öffnen**. Prüfen: `shasum -a 256 -c SHA256SUMS.txt --ignore-missing`.

## Datenschutz

| Daten | Speicherort |
|---|---|
| Bibliothek, Status, Bewertungen, manuelle Spiele, Emulatoren | `~/Library/Application Support/Ludotheque/` |
| Plattform-Zugangsdaten | macOS-Schlüsselbund |
| Cover und Logos | `~/Library/Caches/Ludotheque/` |

Kontaktiert werden nur die Plattformen, die du verbindest, und öffentliche Metadatendienste (GOG GamesDB, PCGamingWiki, Steam, GOG, libretro-Vorschaubilder, Googles Symboldienst). Die Anmeldungen bei GOG, Epic und PlayStation nutzen die öffentlichen Client-IDs der offiziellen Clients, wie Heroic, Legendary und psn-api. Automatische Updates (Sparkle) kontaktieren nur `github.com` (abschaltbar unter Optionen › Allgemein › Updates); jedes Update wird vor der Installation per EdDSA-Signatur geprüft.

**Bekannte Grenzen**: GOG, Epic, PlayStation, Nintendo und Humble nutzen inoffizielle APIs, die sich ändern können; Apple und Google bieten keine Kauf-API; Leistungsurteile sind Schätzungen.

## Selbst bauen

```sh
# macOS 14+, Xcode oder Command Line Tools (Swift 5.10+)
./scripts/build-app.sh       # → dist/ App, .dmg, .pkg und SHA256SUMS.txt
```

Die optionalen Variablen `SIGN_IDENTITY`, `SIGN_INSTALLER_IDENTITY` und `NOTARY_PROFILE` erzeugen signierte, notarisierte Installer. Die Texte stehen in `Resources/<Sprache>.lproj/Localizable.strings`.

## Lizenz

GNU GPL v3 oder später – siehe [LICENSE](LICENSE). Ludothèque ist mit keiner der genannten Plattformen verbunden; Namen und Logos gehören ihren Inhabern.

---

Eine Sicherheitslücke gefunden? Bitte privat melden (siehe [SECURITY.md](SECURITY.md)), nicht in einem öffentlichen Issue.

## Weitere freie Software von jeremdevgit

Alle kostenlos, quelloffen und werbefrei.

**🛠️ System & Hardware** — [Boîte à outils](https://github.com/jeremdevgit/boite-a-outils) · [rJb](https://github.com/jeremdevgit/rjb) · [LJ Hub](https://github.com/jeremdevgit/lj-hub) · [Decklight](https://github.com/jeremdevgit/decklight)

**📒 Produktivität & Daten** — [Carnet de notes](https://github.com/jeremdevgit/carnet-rust) · [JMeca](https://github.com/jeremdevgit/jmeca) · [Suite Libre](https://jeremdevgit.github.io/suite-libre/)

**🎮 Musik & Spiele** — [Pomme](https://github.com/jeremdevgit/pomme) · [AutoDex](https://github.com/jeremdevgit/autodex) · [Batailles de France](https://github.com/jeremdevgit/batailles-de-france)
