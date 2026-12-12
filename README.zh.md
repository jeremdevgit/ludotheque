<p align="center"><img src="captures/icone.png" width="112" alt=""></p>

<h1 align="center">Ludothèque</h1>

<p align="center"><b>在 Mac 上集中管理所有游戏：Steam、Epic、GOG、Xbox、PlayStation、Nintendo、模拟器等。</b></p>

<p align="center"><img src="https://img.shields.io/badge/%F0%9F%8E%AE%20Music%20%26%20games-macOS-c2410c?style=flat-square" alt="音乐与游戏"> <a href="https://github.com/jeremdevgit/ludotheque/releases"><img src="https://img.shields.io/github/v/release/jeremdevgit/ludotheque?include_prereleases&style=flat-square&label=version" alt="version"></a> <a href="LICENSE"><img src="https://img.shields.io/badge/license-GPL--3.0--or--later-555?style=flat-square" alt="GPL-3.0-or-later"></a></p>

<p align="center"><a href="README.md">English</a> · <a href="README.fr.md">Français</a> · <a href="README.es.md">Español</a> · <a href="README.de.md">Deutsch</a> · <a href="README.it.md">Italiano</a> · <a href="README.pt.md">Português</a> · <b>简体中文</b> · <a href="README.ja.md">日本語</a></p>

<p align="center"><a href="https://github.com/jeremdevgit/ludotheque/releases/latest"><b>⬇ 下载</b></a></p>

![游戏库](captures/en/bibliotheque.jpg)

一款原生 Mac 游戏启动器（SwiftUI，Apple Silicon + Intel 通用），理念类似 Playnite：所有商店、所有模拟器，汇聚在一个游戏库里。

## 概览

| | |
|---|---|
| **类别** | 🎮 音乐与游戏 |
| **平台** | macOS |
| **界面语言** | 8 种语言（英、法、西、德、意、葡、中、日） |
| **价格** | 免费、开源、无广告、无遥测 |
| **状态** | 稳定版 |
| **许可证** | [GPL-3.0-or-later](LICENSE) |

## 功能

- **30 多个平台**：Steam、Epic、GOG、Xbox / Microsoft、PlayStation、Nintendo、Battle.net、EA、Ubisoft Connect、Riot、itch.io、Amazon、Humble、App Store / Apple Arcade、Google Play 游戏、CrossOver / Wine、PlayCover、模拟器……
- **自动检测**已安装的游戏，**平台管理器**（⇧⌘P）可登录账号或导入 Apple 和 Google 的数据导出。
- **每款游戏一个封面**：重复条目会合并，并显示各平台的标志。
- **筛选和保存视图**，游戏页面含状态、评分、标签和备注，游戏时长、随机选游戏、统计、成就（Steam、Xbox、PlayStation）。
- **模拟器**：Ryujinx、Dolphin、Cemu、Azahar、melonDS、mGBA、PPSSPP、DuckStation、PCSX2、OpenEmu、RetroArch 的配置，支持导入 ROM 和封面。
- 全屏 **TV 模式**，可用手柄操作（⇧⌘T）。
- **我的 Mac 能跑吗？** 将你的 Mac 与配置要求对比，并为 Windows 游戏推荐最佳运行方式（含反作弊检测）。
- **优惠**：免费游戏（GamerPower），愿望单降价提醒。

<p><img src="captures/en/accueil.png" alt="首页" width="49%"> <img src="captures/en/statistiques.png" alt="统计" width="49%"></p>

*演示游戏库由免费开源游戏组成，封面为自动生成。*

## 开始使用

从[最新版本](https://github.com/jeremdevgit/ludotheque/releases/latest)下载 `.pkg`（推荐）或 `.dmg`——需要 macOS 14 或更高版本。`.pkg` 会关闭并替换旧版本，保留游戏库、设置和钥匙串中的凭据。应用未经公证：首次请 **右键 › 打开**。校验：`shasum -a 256 -c SHA256SUMS.txt --ignore-missing`。

## 隐私

| 数据 | 位置 |
|---|---|
| 游戏库、状态、评分、手动添加的游戏、模拟器 | `~/Library/Application Support/Ludotheque/` |
| 平台凭据 | macOS 钥匙串 |
| 封面和标志 | `~/Library/Caches/Ludotheque/` |

只会连接你绑定的平台和公开的元数据服务（GOG GamesDB、PCGamingWiki、Steam、GOG、libretro 缩略图、Google 图标服务）。GOG、Epic 和 PlayStation 登录使用官方客户端的公开客户端 ID，与 Heroic、Legendary 和 psn-api 相同。 自动更新（Sparkle）只会连接 `github.com`（可在“选项 › 通用 › 更新”中关闭）；每次更新在安装前都会通过 EdDSA 签名验证。

**已知限制**：GOG、Epic、PlayStation、Nintendo 和 Humble 使用非官方 API，可能会变化；Apple 和 Google 没有购买记录 API；性能评估仅为估算。

## 从源码构建

```sh
# macOS 14+，Xcode 或 Command Line Tools（Swift 5.10+）
./scripts/build-app.sh       # → dist/ 应用、.dmg、.pkg 和 SHA256SUMS.txt
```

可选变量 `SIGN_IDENTITY`、`SIGN_INSTALLER_IDENTITY` 和 `NOTARY_PROFILE` 可生成已签名并公证的安装程序。文本位于 `Resources/<语言>.lproj/Localizable.strings`。

## 许可证

GNU GPL v3 或更高版本，见 [LICENSE](LICENSE)。Ludothèque 与文中提到的任何平台均无关联；名称和标志归其所有者。

---

发现安全漏洞？请私下报告（见 [SECURITY.md](SECURITY.md)），不要发公开 issue。

## jeremdevgit 的其他自由软件

全部免费、开源、无广告。

**🛠️ 系统与硬件** — [Boîte à outils](https://github.com/jeremdevgit/boite-a-outils) · [rJb](https://github.com/jeremdevgit/rjb) · [LJ Hub](https://github.com/jeremdevgit/lj-hub) · [Decklight](https://github.com/jeremdevgit/decklight)

**📒 效率与数据** — [Carnet de notes](https://github.com/jeremdevgit/carnet-rust) · [JMeca](https://github.com/jeremdevgit/jmeca) · [Suite Libre](https://jeremdevgit.github.io/suite-libre/)

**🎮 音乐与游戏** — [Pomme](https://github.com/jeremdevgit/pomme) · [AutoDex](https://github.com/jeremdevgit/autodex) · [Batailles de France](https://github.com/jeremdevgit/batailles-de-france)
