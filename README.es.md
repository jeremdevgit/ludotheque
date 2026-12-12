<p align="center"><img src="captures/icone.png" width="112" alt=""></p>

<h1 align="center">Ludothèque</h1>

<p align="center"><b>Todos tus juegos en un solo lugar en Mac: Steam, Epic, GOG, Xbox, PlayStation, Nintendo, emuladores y más.</b></p>

<p align="center"><img src="https://img.shields.io/badge/%F0%9F%8E%AE%20Music%20%26%20games-macOS-c2410c?style=flat-square" alt="Música y juegos"> <a href="https://github.com/jeremdevgit/ludotheque/releases"><img src="https://img.shields.io/github/v/release/jeremdevgit/ludotheque?include_prereleases&style=flat-square&label=version" alt="version"></a> <a href="LICENSE"><img src="https://img.shields.io/badge/license-GPL--3.0--or--later-555?style=flat-square" alt="GPL-3.0-or-later"></a></p>

<p align="center"><a href="README.md">English</a> · <a href="README.fr.md">Français</a> · <b>Español</b> · <a href="README.de.md">Deutsch</a> · <a href="README.it.md">Italiano</a> · <a href="README.pt.md">Português</a> · <a href="README.zh.md">简体中文</a> · <a href="README.ja.md">日本語</a></p>

<p align="center"><a href="https://github.com/jeremdevgit/ludotheque/releases/latest"><b>⬇ Descargar</b></a></p>

![La biblioteca](captures/en/bibliotheque.jpg)

Un lanzador nativo para Mac (SwiftUI, universal Apple Silicon + Intel) al estilo de Playnite: todas las tiendas, todos los emuladores, una sola biblioteca.

## De un vistazo

| | |
|---|---|
| **Categoría** | 🎮 Música y juegos |
| **Plataformas** | macOS |
| **Interfaz** | 8 idiomas (EN, FR, ES, DE, IT, PT, ZH, JA) |
| **Precio** | Gratis, de código abierto, sin anuncios ni telemetría |
| **Estado** | Estable |
| **Licencia** | [GPL-3.0-or-later](LICENSE) |

## Funciones

- **Más de 30 plataformas**: Steam, Epic, GOG, Xbox / Microsoft, PlayStation, Nintendo, Battle.net, EA, Ubisoft Connect, Riot, itch.io, Amazon, Humble, App Store / Apple Arcade, Google Play Juegos, CrossOver / Wine, PlayCover, emulación…
- **Detección automática** de los juegos instalados y un **gestor de plataformas** (⇧⌘P) para iniciar sesión o importar las exportaciones de datos de Apple y Google.
- **Una portada por juego**: los duplicados se agrupan con el logotipo de cada plataforma.
- **Filtros y vistas guardadas**, fichas con estado, nota, etiquetas y apuntes, tiempo de juego, juego al azar, estadísticas, logros (Steam, Xbox, PlayStation).
- **Emuladores**: perfiles para Ryujinx, Dolphin, Cemu, Azahar, melonDS, mGBA, PPSSPP, DuckStation, PCSX2, OpenEmu, RetroArch, con importación de ROM y portadas.
- **Modo TV** a pantalla completa con mando (⇧⌘T).
- **¿Puede mi Mac moverlo?** Compara tu Mac con los requisitos y propone la mejor forma de jugar a juegos de Windows (con detección de antitrampas).
- **Ofertas**: juegos gratis (GamerPower), lista de deseos con alertas de precio.

<p><img src="captures/en/accueil.png" alt="Inicio" width="49%"> <img src="captures/en/statistiques.png" alt="Estadísticas" width="49%"></p>

*Biblioteca de demostración con juegos libres y gratuitos y portadas generadas.*

## Para empezar

Descarga el `.pkg` (recomendado) o el `.dmg` de la [última versión](https://github.com/jeremdevgit/ludotheque/releases/latest) — macOS 14 o posterior. El `.pkg` cierra y reemplaza la versión anterior, conservando biblioteca, ajustes y credenciales del llavero. La app no está notarizada: la primera vez, **clic derecho › Abrir**. Comprobación: `shasum -a 256 -c SHA256SUMS.txt --ignore-missing`.

## Privacidad

| Datos | Ubicación |
|---|---|
| Biblioteca, estados, notas, juegos manuales, emuladores | `~/Library/Application Support/Ludotheque/` |
| Credenciales de las plataformas | Llavero de macOS |
| Portadas y logotipos | `~/Library/Caches/Ludotheque/` |

Solo se contactan las plataformas que conectas y servicios públicos de metadatos (GOG GamesDB, PCGamingWiki, Steam, GOG, miniaturas de libretro, servicio de iconos de Google). Los inicios de sesión de GOG, Epic y PlayStation usan los ID públicos de los clientes oficiales, igual que Heroic, Legendary y psn-api. Las actualizaciones automáticas (Sparkle) solo contactan con `github.com` (se pueden desactivar en Opciones › General › Actualizaciones); cada actualización se verifica con una firma EdDSA antes de instalarse.

**Límites conocidos**: GOG, Epic, PlayStation, Nintendo y Humble usan API no oficiales que pueden cambiar; Apple y Google no tienen API de compras; los veredictos de rendimiento son estimaciones.

## Compilar

```sh
# macOS 14+, Xcode o Command Line Tools (Swift 5.10+)
./scripts/build-app.sh       # → dist/ app, .dmg, .pkg y SHA256SUMS.txt
```

Las variables opcionales `SIGN_IDENTITY`, `SIGN_INSTALLER_IDENTITY` y `NOTARY_PROFILE` generan instaladores firmados y notarizados. Los textos están en `Resources/<idioma>.lproj/Localizable.strings`.

## Licencia

GNU GPL v3 o posterior — ver [LICENSE](LICENSE). Ludothèque no está afiliada a ninguna de las plataformas mencionadas; nombres y logotipos pertenecen a sus propietarios.

---

¿Has encontrado una vulnerabilidad? Infórmala en privado (consulta [SECURITY.md](SECURITY.md)) y no en una incidencia pública.

## Más software libre de jeremdevgit

Todos gratuitos, de código abierto y sin anuncios.

**🛠️ Sistema y hardware** — [Boîte à outils](https://github.com/jeremdevgit/boite-a-outils) · [rJb](https://github.com/jeremdevgit/rjb) · [LJ Hub](https://github.com/jeremdevgit/lj-hub) · [Decklight](https://github.com/jeremdevgit/decklight)

**📒 Productividad y datos** — [Carnet de notes](https://github.com/jeremdevgit/carnet-rust) · [JMeca](https://github.com/jeremdevgit/jmeca) · [Suite Libre](https://jeremdevgit.github.io/suite-libre/)

**🎮 Música y juegos** — [Pomme](https://github.com/jeremdevgit/pomme) · [AutoDex](https://github.com/jeremdevgit/autodex) · [Batailles de France](https://github.com/jeremdevgit/batailles-de-france)
