<p align="center"><img src="captures/icone.png" width="112" alt=""></p>

<h1 align="center">Ludothèque</h1>

<p align="center"><b>Mac のゲームをひとまとめに：Steam、Epic、GOG、Xbox、PlayStation、Nintendo、エミュレーターなど。</b></p>

<p align="center"><img src="https://img.shields.io/badge/%F0%9F%8E%AE%20Music%20%26%20games-macOS-c2410c?style=flat-square" alt="音楽とゲーム"> <a href="https://github.com/jeremdevgit/ludotheque/releases"><img src="https://img.shields.io/github/v/release/jeremdevgit/ludotheque?include_prereleases&style=flat-square&label=version" alt="version"></a> <a href="LICENSE"><img src="https://img.shields.io/badge/license-GPL--3.0--or--later-555?style=flat-square" alt="GPL-3.0-or-later"></a></p>

<p align="center"><a href="README.md">English</a> · <a href="README.fr.md">Français</a> · <a href="README.es.md">Español</a> · <a href="README.de.md">Deutsch</a> · <a href="README.it.md">Italiano</a> · <a href="README.pt.md">Português</a> · <a href="README.zh.md">简体中文</a> · <b>日本語</b></p>

<p align="center"><a href="https://github.com/jeremdevgit/ludotheque/releases/latest"><b>⬇ ダウンロード</b></a></p>

![ライブラリ](captures/en/bibliotheque.jpg)

Playnite の考え方を受け継いだ Mac ネイティブのランチャー（SwiftUI、Apple Silicon + Intel ユニバーサル）：すべてのストア、すべてのエミュレーターを、ひとつのライブラリに。

## 概要

| | |
|---|---|
| **カテゴリー** | 🎮 音楽とゲーム |
| **対応環境** | macOS |
| **表示言語** | 8 言語（英・仏・西・独・伊・葡・中・日） |
| **価格** | 無料・オープンソース・広告なし・テレメトリーなし |
| **ステータス** | 安定版 |
| **ライセンス** | [GPL-3.0-or-later](LICENSE) |

## 機能

- **30 以上のプラットフォーム**：Steam、Epic、GOG、Xbox / Microsoft、PlayStation、Nintendo、Battle.net、EA、Ubisoft Connect、Riot、itch.io、Amazon、Humble、App Store / Apple Arcade、Google Play Games、CrossOver / Wine、PlayCover、エミュレーション など。
- インストール済みゲームの**自動検出**と、サインインや Apple・Google のデータエクスポートを取り込む**プラットフォームマネージャー**（⇧⌘P）。
- **1 ゲームに 1 枚のカバー**：重複は各プラットフォームのロゴ付きでまとめて表示。
- **フィルターと保存ビュー**、ステータス・評価・タグ・メモ付きのゲームページ、プレイ時間、ランダム選択、統計、実績（Steam、Xbox、PlayStation）。
- **エミュレーター**：Ryujinx、Dolphin、Cemu、Azahar、melonDS、mGBA、PPSSPP、DuckStation、PCSX2、OpenEmu、RetroArch のプロファイル、ROM とカバーの取り込み。
- ゲームパッドで操作できるフルスクリーンの **TV モード**（⇧⌘T）。
- **この Mac で動く？** 必要スペックと比較し、Windows ゲームの最適な遊び方を提案（アンチチートの検出付き）。
- **お得情報**：無料ゲーム（GamerPower）、値下げ通知付きウィッシュリスト。

<p><img src="captures/en/accueil.png" alt="ホーム" width="49%"> <img src="captures/en/statistiques.png" alt="統計" width="49%"></p>

*無料のオープンソースゲームと自動生成したカバーによるデモライブラリです。*

## はじめかた

[最新リリース](https://github.com/jeremdevgit/ludotheque/releases/latest)から `.pkg`（推奨）または `.dmg` をダウンロードします（macOS 14 以降）。`.pkg` は旧バージョンを終了して置き換え、ライブラリ、設定、キーチェーンの認証情報は保持されます。公証されていないため、初回は **右クリック › 開く** を使ってください。確認：`shasum -a 256 -c SHA256SUMS.txt --ignore-missing`。

## プライバシー

| データ | 保存場所 |
|---|---|
| ライブラリ、ステータス、評価、手動登録したゲーム、エミュレーター | `~/Library/Application Support/Ludotheque/` |
| プラットフォームの認証情報 | macOS キーチェーン |
| カバーとロゴ | `~/Library/Caches/Ludotheque/` |

接続するのは、あなたが連携したプラットフォームと公開メタデータサービス（GOG GamesDB、PCGamingWiki、Steam、GOG、libretro のサムネイル、Google のアイコンサービス）だけです。GOG、Epic、PlayStation のサインインには、Heroic、Legendary、psn-api と同じく公式クライアントの公開クライアント ID を使います。 自動アップデート（Sparkle）は `github.com` のみに接続します（「オプション › 一般 › アップデート」でオフにできます）。すべてのアップデートはインストール前に EdDSA 署名で検証されます。

**既知の制限**：GOG、Epic、PlayStation、Nintendo、Humble は非公式 API を使うため変更される可能性があります。Apple と Google には購入履歴 API がありません。性能判定は推定値です。

## ソースからビルド

```sh
# macOS 14+、Xcode または Command Line Tools（Swift 5.10+）
./scripts/build-app.sh       # → dist/ にアプリ、.dmg、.pkg、SHA256SUMS.txt
```

任意の変数 `SIGN_IDENTITY`、`SIGN_INSTALLER_IDENTITY`、`NOTARY_PROFILE` を使うと、署名・公証済みのインストーラーを作れます。テキストは `Resources/<言語>.lproj/Localizable.strings` にあります。

## ライセンス

GNU GPL v3 以降 — [LICENSE](LICENSE) を参照。Ludothèque は記載のどのプラットフォームとも提携していません。名称とロゴは各所有者のものです。

---

脆弱性を見つけたら、公開 Issue ではなく非公開で報告してください（[SECURITY.md](SECURITY.md) を参照）。

## jeremdevgit のその他のフリーソフトウェア

すべて無料・オープンソース・広告なし。

**🛠️ システムとハードウェア** — [Boîte à outils](https://github.com/jeremdevgit/boite-a-outils) · [rJb](https://github.com/jeremdevgit/rjb) · [LJ Hub](https://github.com/jeremdevgit/lj-hub) · [Decklight](https://github.com/jeremdevgit/decklight)

**📒 生産性とデータ** — [Carnet de notes](https://github.com/jeremdevgit/carnet-rust) · [JMeca](https://github.com/jeremdevgit/jmeca) · [Suite Libre](https://jeremdevgit.github.io/suite-libre/)

**🎮 音楽とゲーム** — [Pomme](https://github.com/jeremdevgit/pomme) · [AutoDex](https://github.com/jeremdevgit/autodex) · [Batailles de France](https://github.com/jeremdevgit/batailles-de-france)
