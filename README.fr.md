<p align="center"><img src="captures/icone.png" width="112" alt=""></p>

<h1 align="center">Ludothèque</h1>

<p align="center"><b>Tous vos jeux au même endroit sur Mac : Steam, Epic, GOG, Xbox, PlayStation, Nintendo, émulateurs et plus.</b></p>

<p align="center"><img src="https://img.shields.io/badge/%F0%9F%8E%AE%20Music%20%26%20games-macOS-c2410c?style=flat-square" alt="Musique et jeux"> <a href="https://github.com/jeremdevgit/ludotheque/releases"><img src="https://img.shields.io/github/v/release/jeremdevgit/ludotheque?include_prereleases&style=flat-square&label=version" alt="version"></a> <a href="LICENSE"><img src="https://img.shields.io/badge/license-GPL--3.0--or--later-555?style=flat-square" alt="GPL-3.0-or-later"></a></p>

<p align="center"><a href="README.md">English</a> · <b>Français</b> · <a href="README.es.md">Español</a> · <a href="README.de.md">Deutsch</a> · <a href="README.it.md">Italiano</a> · <a href="README.pt.md">Português</a> · <a href="README.zh.md">简体中文</a> · <a href="README.ja.md">日本語</a></p>

<p align="center"><a href="https://github.com/jeremdevgit/ludotheque/releases/latest"><b>⬇ Télécharger</b></a></p>

![La bibliothèque](captures/bibliotheque.jpg)

Un lanceur natif pour Mac (SwiftUI, universel Apple Silicon + Intel) dans l'esprit de Playnite : toutes les boutiques, tous les émulateurs, une seule bibliothèque.

## En bref

| | |
|---|---|
| **Catégorie** | 🎮 Musique et jeux |
| **Plateformes** | macOS |
| **Interface** | 8 langues (EN, FR, ES, DE, IT, PT, ZH, JA) |
| **Prix** | Gratuit, open source, sans publicité ni télémétrie |
| **État** | Stable |
| **Licence** | [GPL-3.0-or-later](LICENSE) |

## Fonctions

- **Plus de 30 plateformes** : Steam, Epic, GOG, Xbox / Microsoft, PlayStation, Nintendo, Battle.net, EA, Ubisoft Connect, Riot, itch.io, Amazon, Humble, App Store / Apple Arcade, Google Play Jeux, CrossOver / Wine, PlayCover, émulation…
- **Détection automatique** des jeux installés et **gestionnaire de plateformes** (⇧⌘P) pour se connecter ou importer les exports de données Apple et Google.
- **Une jaquette par jeu** : les doublons sont regroupés avec le logo de chaque plateforme.
- **Filtres et vues enregistrées**, fiches de jeu avec statut, note, étiquettes et notes, temps de jeu, jeu au hasard, statistiques, succès (Steam, Xbox, PlayStation).
- **Émulateurs** : profils Ryujinx, Dolphin, Cemu, Azahar, melonDS, mGBA, PPSSPP, DuckStation, PCSX2, OpenEmu, RetroArch, avec import de ROM et jaquettes.
- **Mode TV** plein écran à la manette (⇧⌘T).
- **Mon Mac peut-il le faire tourner ?** Compare votre Mac à la configuration requise et propose la meilleure façon de jouer aux jeux Windows (avec détection des anti-triche).
- **Bons plans** : jeux gratuits (GamerPower), liste de souhaits avec alertes de prix.

<p><img src="captures/accueil.png" alt="Accueil" width="49%"> <img src="captures/statistiques.png" alt="Statistiques" width="49%"></p>

*Bibliothèque de démonstration de jeux libres et gratuits, jaquettes générées.*

## Pour commencer

Téléchargez le `.pkg` (recommandé) ou le `.dmg` depuis la [dernière version](https://github.com/jeremdevgit/ludotheque/releases/latest) — macOS 14 ou plus récent. Le `.pkg` ferme et remplace l'ancienne version en gardant bibliothèque, réglages et identifiants du trousseau. L'application n'est pas notarisée : la première fois, **clic droit › Ouvrir**. Vérification : `shasum -a 256 -c SHA256SUMS.txt --ignore-missing`.

## Confidentialité

| Données | Emplacement |
|---|---|
| Bibliothèque, statuts, notes, jeux manuels, émulateurs | `~/Library/Application Support/Ludotheque/` |
| Identifiants des plateformes | Trousseau macOS |
| Jaquettes et logos | `~/Library/Caches/Ludotheque/` |

Seules les plateformes que vous connectez et des services de métadonnées publics sont contactés (GOG GamesDB, PCGamingWiki, Steam, GOG, vignettes libretro, service d'icônes de Google). Les connexions GOG, Epic et PlayStation utilisent les identifiants publics des clients officiels, comme Heroic, Legendary et psn-api. Les mises à jour automatiques (Sparkle) interrogent uniquement `github.com` (désactivables dans Options › Général › Mises à jour) ; chaque mise à jour est vérifiée par signature EdDSA avant installation.

**Limites connues** : GOG, Epic, PlayStation, Nintendo et Humble passent par des API non officielles qui peuvent changer ; Apple et Google n'ont pas d'API d'achats ; les verdicts de performance sont des estimations.

## Compiler

```sh
# macOS 14+, Xcode ou Command Line Tools (Swift 5.10+)
./scripts/build-app.sh       # → dist/ application, .dmg, .pkg et SHA256SUMS.txt
```

Les variables facultatives `SIGN_IDENTITY`, `SIGN_INSTALLER_IDENTITY` et `NOTARY_PROFILE` produisent des installateurs signés et notarisés. Les textes sont dans `Resources/<langue>.lproj/Localizable.strings`.

## Licence

GNU GPL v3 ou ultérieure — voir [LICENSE](LICENSE). Ludothèque n'est affiliée à aucune des plateformes citées ; noms et logos appartiennent à leurs propriétaires.

---

Une faille de sécurité ? Signalez-la en privé (voir [SECURITY.md](SECURITY.md)) plutôt que dans un ticket public.

## Mes autres logiciels libres

Tous gratuits, open source et sans publicité.

**🛠️ Système et matériel** — [Boîte à outils](https://github.com/jeremdevgit/boite-a-outils) · [rJb](https://github.com/jeremdevgit/rjb) · [LJ Hub](https://github.com/jeremdevgit/lj-hub) · [Decklight](https://github.com/jeremdevgit/decklight)

**📒 Productivité et données** — [Carnet de notes](https://github.com/jeremdevgit/carnet-rust) · [JMeca](https://github.com/jeremdevgit/jmeca) · [Suite Libre](https://jeremdevgit.github.io/suite-libre/)

**🎮 Musique et jeux** — [Pomme](https://github.com/jeremdevgit/pomme) · [AutoDex](https://github.com/jeremdevgit/autodex) · [Batailles de France](https://github.com/jeremdevgit/batailles-de-france)
