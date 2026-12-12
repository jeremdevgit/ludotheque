<p align="center"><img src="captures/icone.png" width="112" alt=""></p>

<h1 align="center">Ludothèque</h1>

<p align="center"><b>Tutti i tuoi giochi in un unico posto su Mac: Steam, Epic, GOG, Xbox, PlayStation, Nintendo, emulatori e altro.</b></p>

<p align="center"><img src="https://img.shields.io/badge/%F0%9F%8E%AE%20Music%20%26%20games-macOS-c2410c?style=flat-square" alt="Musica e giochi"> <a href="https://github.com/jeremdevgit/ludotheque/releases"><img src="https://img.shields.io/github/v/release/jeremdevgit/ludotheque?include_prereleases&style=flat-square&label=version" alt="version"></a> <a href="LICENSE"><img src="https://img.shields.io/badge/license-GPL--3.0--or--later-555?style=flat-square" alt="GPL-3.0-or-later"></a></p>

<p align="center"><a href="README.md">English</a> · <a href="README.fr.md">Français</a> · <a href="README.es.md">Español</a> · <a href="README.de.md">Deutsch</a> · <b>Italiano</b> · <a href="README.pt.md">Português</a> · <a href="README.zh.md">简体中文</a> · <a href="README.ja.md">日本語</a></p>

<p align="center"><a href="https://github.com/jeremdevgit/ludotheque/releases/latest"><b>⬇ Scarica</b></a></p>

![La libreria](captures/en/bibliotheque.jpg)

Un launcher nativo per Mac (SwiftUI, universale Apple Silicon + Intel) nello spirito di Playnite: tutti gli store, tutti gli emulatori, un'unica libreria.

## In breve

| | |
|---|---|
| **Categoria** | 🎮 Musica e giochi |
| **Piattaforme** | macOS |
| **Interfaccia** | 8 lingue (EN, FR, ES, DE, IT, PT, ZH, JA) |
| **Prezzo** | Gratuito, open source, senza pubblicità né telemetria |
| **Stato** | Stabile |
| **Licenza** | [GPL-3.0-or-later](LICENSE) |

## Funzioni

- **Oltre 30 piattaforme**: Steam, Epic, GOG, Xbox / Microsoft, PlayStation, Nintendo, Battle.net, EA, Ubisoft Connect, Riot, itch.io, Amazon, Humble, App Store / Apple Arcade, Google Play Giochi, CrossOver / Wine, PlayCover, emulazione…
- **Rilevamento automatico** dei giochi installati e un **gestore delle piattaforme** (⇧⌘P) per accedere o importare gli export di dati di Apple e Google.
- **Una copertina per gioco**: i duplicati sono raggruppati con il logo di ogni piattaforma.
- **Filtri e viste salvate**, schede con stato, voto, tag e note, tempo di gioco, gioco a caso, statistiche, obiettivi (Steam, Xbox, PlayStation).
- **Emulatori**: profili per Ryujinx, Dolphin, Cemu, Azahar, melonDS, mGBA, PPSSPP, DuckStation, PCSX2, OpenEmu, RetroArch, con importazione di ROM e copertine.
- **Modalità TV** a schermo intero con il gamepad (⇧⌘T).
- **Il mio Mac lo fa girare?** Confronta il tuo Mac con i requisiti e suggerisce il modo migliore per giocare ai titoli Windows (con rilevamento anti-cheat).
- **Offerte**: giochi gratuiti (GamerPower), lista dei desideri con avvisi di prezzo.

<p><img src="captures/en/accueil.png" alt="Home" width="49%"> <img src="captures/en/statistiques.png" alt="Statistiche" width="49%"></p>

*Libreria dimostrativa di giochi liberi e gratuiti con copertine generate.*

## Per iniziare

Scarica il `.pkg` (consigliato) o il `.dmg` dalla [versione più recente](https://github.com/jeremdevgit/ludotheque/releases/latest) — macOS 14 o successivo. Il `.pkg` chiude e sostituisce la versione precedente mantenendo libreria, impostazioni e credenziali nel portachiavi. L'app non è notarizzata: la prima volta, **clic destro › Apri**. Verifica: `shasum -a 256 -c SHA256SUMS.txt --ignore-missing`.

## Privacy

| Dati | Posizione |
|---|---|
| Libreria, stati, voti, giochi manuali, emulatori | `~/Library/Application Support/Ludotheque/` |
| Credenziali delle piattaforme | Portachiavi di macOS |
| Copertine e loghi | `~/Library/Caches/Ludotheque/` |

Vengono contattate solo le piattaforme che colleghi e servizi pubblici di metadati (GOG GamesDB, PCGamingWiki, Steam, GOG, miniature libretro, servizio icone di Google). Gli accessi a GOG, Epic e PlayStation usano gli ID pubblici dei client ufficiali, come Heroic, Legendary e psn-api. Gli aggiornamenti automatici (Sparkle) contattano solo `github.com` (disattivabili in Opzioni › Generali › Aggiornamenti); ogni aggiornamento è verificato con una firma EdDSA prima dell'installazione.

**Limiti noti**: GOG, Epic, PlayStation, Nintendo e Humble usano API non ufficiali che possono cambiare; Apple e Google non offrono API per gli acquisti; i giudizi sulle prestazioni sono stime.

## Compilare

```sh
# macOS 14+, Xcode o Command Line Tools (Swift 5.10+)
./scripts/build-app.sh       # → dist/ app, .dmg, .pkg e SHA256SUMS.txt
```

Le variabili facoltative `SIGN_IDENTITY`, `SIGN_INSTALLER_IDENTITY` e `NOTARY_PROFILE` producono installer firmati e notarizzati. I testi sono in `Resources/<lingua>.lproj/Localizable.strings`.

## Licenza

GNU GPL v3 o successiva — vedi [LICENSE](LICENSE). Ludothèque non è affiliata a nessuna delle piattaforme citate; nomi e loghi appartengono ai rispettivi proprietari.

---

Hai trovato una vulnerabilità? Segnalala in privato (vedi [SECURITY.md](SECURITY.md)) e non in una issue pubblica.

## Altro software libero di jeremdevgit

Tutti gratuiti, open source e senza pubblicità.

**🛠️ Sistema e hardware** — [Boîte à outils](https://github.com/jeremdevgit/boite-a-outils) · [rJb](https://github.com/jeremdevgit/rjb) · [LJ Hub](https://github.com/jeremdevgit/lj-hub) · [Decklight](https://github.com/jeremdevgit/decklight)

**📒 Produttività e dati** — [Carnet de notes](https://github.com/jeremdevgit/carnet-rust) · [JMeca](https://github.com/jeremdevgit/jmeca) · [Suite Libre](https://jeremdevgit.github.io/suite-libre/)

**🎮 Musica e giochi** — [Pomme](https://github.com/jeremdevgit/pomme) · [AutoDex](https://github.com/jeremdevgit/autodex) · [Batailles de France](https://github.com/jeremdevgit/batailles-de-france)
