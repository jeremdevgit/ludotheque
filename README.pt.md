<p align="center"><img src="captures/icone.png" width="112" alt=""></p>

<h1 align="center">Ludothèque</h1>

<p align="center"><b>Todos os seus jogos num só lugar no Mac: Steam, Epic, GOG, Xbox, PlayStation, Nintendo, emuladores e mais.</b></p>

<p align="center"><img src="https://img.shields.io/badge/%F0%9F%8E%AE%20Music%20%26%20games-macOS-c2410c?style=flat-square" alt="Música e jogos"> <a href="https://github.com/jeremdevgit/ludotheque/releases"><img src="https://img.shields.io/github/v/release/jeremdevgit/ludotheque?include_prereleases&style=flat-square&label=version" alt="version"></a> <a href="LICENSE"><img src="https://img.shields.io/badge/license-GPL--3.0--or--later-555?style=flat-square" alt="GPL-3.0-or-later"></a></p>

<p align="center"><a href="README.md">English</a> · <a href="README.fr.md">Français</a> · <a href="README.es.md">Español</a> · <a href="README.de.md">Deutsch</a> · <a href="README.it.md">Italiano</a> · <b>Português</b> · <a href="README.zh.md">简体中文</a> · <a href="README.ja.md">日本語</a></p>

<p align="center"><a href="https://github.com/jeremdevgit/ludotheque/releases/latest"><b>⬇ Transferir</b></a></p>

![A biblioteca](captures/en/bibliotheque.jpg)

Um lançador nativo para Mac (SwiftUI, universal Apple Silicon + Intel) no espírito do Playnite: todas as lojas, todos os emuladores, uma só biblioteca.

## Em resumo

| | |
|---|---|
| **Categoria** | 🎮 Música e jogos |
| **Plataformas** | macOS |
| **Interface** | 8 idiomas (EN, FR, ES, DE, IT, PT, ZH, JA) |
| **Preço** | Gratuito, de código aberto, sem anúncios nem telemetria |
| **Estado** | Estável |
| **Licença** | [GPL-3.0-or-later](LICENSE) |

## Funções

- **Mais de 30 plataformas**: Steam, Epic, GOG, Xbox / Microsoft, PlayStation, Nintendo, Battle.net, EA, Ubisoft Connect, Riot, itch.io, Amazon, Humble, App Store / Apple Arcade, Google Play Jogos, CrossOver / Wine, PlayCover, emulação…
- **Deteção automática** dos jogos instalados e um **gestor de plataformas** (⇧⌘P) para iniciar sessão ou importar as exportações de dados da Apple e da Google.
- **Uma capa por jogo**: os duplicados são agrupados com o logótipo de cada plataforma.
- **Filtros e vistas guardadas**, fichas com estado, classificação, etiquetas e notas, tempo de jogo, jogo aleatório, estatísticas, conquistas (Steam, Xbox, PlayStation).
- **Emuladores**: perfis para Ryujinx, Dolphin, Cemu, Azahar, melonDS, mGBA, PPSSPP, DuckStation, PCSX2, OpenEmu, RetroArch, com importação de ROM e capas.
- **Modo TV** em ecrã inteiro com comando (⇧⌘T).
- **O meu Mac aguenta?** Compara o seu Mac com os requisitos e sugere a melhor forma de jogar títulos de Windows (com deteção de anti-batota).
- **Promoções**: jogos grátis (GamerPower), lista de desejos com alertas de preço.

<p><img src="captures/en/accueil.png" alt="Início" width="49%"> <img src="captures/en/statistiques.png" alt="Estatísticas" width="49%"></p>

*Biblioteca de demonstração com jogos livres e gratuitos e capas geradas.*

## Começar

Transfira o `.pkg` (recomendado) ou o `.dmg` da [versão mais recente](https://github.com/jeremdevgit/ludotheque/releases/latest) — macOS 14 ou posterior. O `.pkg` fecha e substitui a versão anterior, mantendo biblioteca, definições e credenciais no Porta-chaves. A app não está notarizada: na primeira vez, **clique direito › Abrir**. Verificação: `shasum -a 256 -c SHA256SUMS.txt --ignore-missing`.

## Privacidade

| Dados | Localização |
|---|---|
| Biblioteca, estados, classificações, jogos manuais, emuladores | `~/Library/Application Support/Ludotheque/` |
| Credenciais das plataformas | Porta-chaves do macOS |
| Capas e logótipos | `~/Library/Caches/Ludotheque/` |

Só são contactadas as plataformas que ligar e serviços públicos de metadados (GOG GamesDB, PCGamingWiki, Steam, GOG, miniaturas libretro, serviço de ícones da Google). As sessões GOG, Epic e PlayStation usam os IDs públicos dos clientes oficiais, tal como o Heroic, o Legendary e o psn-api. As atualizações automáticas (Sparkle) só contactam `github.com` (podem ser desativadas em Opções › Geral › Atualizações); cada atualização é verificada por uma assinatura EdDSA antes da instalação.

**Limites conhecidos**: GOG, Epic, PlayStation, Nintendo e Humble usam APIs não oficiais que podem mudar; a Apple e a Google não têm API de compras; os veredictos de desempenho são estimativas.

## Compilar

```sh
# macOS 14+, Xcode ou Command Line Tools (Swift 5.10+)
./scripts/build-app.sh       # → dist/ app, .dmg, .pkg e SHA256SUMS.txt
```

As variáveis opcionais `SIGN_IDENTITY`, `SIGN_INSTALLER_IDENTITY` e `NOTARY_PROFILE` produzem instaladores assinados e notarizados. Os textos estão em `Resources/<idioma>.lproj/Localizable.strings`.

## Licença

GNU GPL v3 ou posterior — ver [LICENSE](LICENSE). A Ludothèque não está afiliada a nenhuma das plataformas mencionadas; nomes e logótipos pertencem aos respetivos proprietários.

---

Encontrou uma vulnerabilidade? Comunique-a em privado (consulte [SECURITY.md](SECURITY.md)) e não num issue público.

## Mais software livre de jeremdevgit

Todos gratuitos, de código aberto e sem anúncios.

**🛠️ Sistema e hardware** — [Boîte à outils](https://github.com/jeremdevgit/boite-a-outils) · [rJb](https://github.com/jeremdevgit/rjb) · [LJ Hub](https://github.com/jeremdevgit/lj-hub) · [Decklight](https://github.com/jeremdevgit/decklight)

**📒 Produtividade e dados** — [Carnet de notes](https://github.com/jeremdevgit/carnet-rust) · [JMeca](https://github.com/jeremdevgit/jmeca) · [Suite Libre](https://jeremdevgit.github.io/suite-libre/)

**🎮 Música e jogos** — [Pomme](https://github.com/jeremdevgit/pomme) · [AutoDex](https://github.com/jeremdevgit/autodex) · [Batailles de France](https://github.com/jeremdevgit/batailles-de-france)
