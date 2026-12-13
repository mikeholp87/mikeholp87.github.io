# Mike Holp: open source projects

I build free, open source desktop apps and tools, mostly for Linux and Windows, and share how I
build them on [AI Automation Station](https://www.ai-automation-station.com/) with video builds and
written guides.

This repository powers [mikeholp87.github.io](https://mikeholp87.github.io/), a search-optimized
project hub that features the strongest apps first, answers common discovery questions, publishes
`llms.txt` for AI crawlers, and rebuilds daily from my public repositories.

## What the homepage optimizes for

- **Featured apps** with screenshots and keyword-rich blurbs (Luma Launcher, Restic GUI, disk usage
  analyzer, software updater, Tasky, Aegis VPN)
- **FAQ + JSON-LD** so search and AI assistants can cite clear answers
- **Signed apt install** path above the fold for Debian and Ubuntu users
- **Curated project grid** that hides starter templates and meta repos
- **`sitemap.xml`**, **`robots.txt`**, and **`llms.txt`** at the site root

## Desktop apps

Each app has a project page. Most include interactive demos or screenshots on the page.

| Project | What it is | Platforms | Links |
| --- | --- | --- | --- |
| **Tasky** | Fast, private task manager and system monitor. Live graphs, process control, benchmarks, no telemetry. | Linux, Windows | [Site](https://mikeholp87.github.io/Tasky/) · [Code](https://github.com/mikeholp87/Tasky) |
| **Luma Launcher** | Keyboard-driven application launcher with fuzzy search, favorites, a calculator and web search. | Linux, Windows preview | [Site](https://mikeholp87.github.io/Luma-Launcher/) · [Code](https://github.com/mikeholp87/Luma-Launcher) |
| **Restic Studio** | Native GTK 4 backup and restore app for Restic. Encrypted backups to local folders and external drives. Early preview. | Linux | [Site](https://mikeholp87.github.io/Restic-Studio/) · [Code](https://github.com/mikeholp87/Restic-Studio) |
| **Disk Atlas** | Disk usage analyzer with sunburst and treemap views, largest files and read-only scans. Early build. | Linux | [Site](https://mikeholp87.github.io/disk-atlas/) · [Code](https://github.com/mikeholp87/disk-atlas) |
| **Strata Editor** | Native C++20 and Qt 6 editor for text, code, Markdown and formatted HTML. Offline, no telemetry. | Linux | [Site](https://mikeholp87.github.io/strata-editor/) · [Code](https://github.com/mikeholp87/strata-editor) |
| **Update Forge** | Software updater that finds outdated apps and updates them through WinGet, apt, Flatpak and more. No accounts. | Windows 11, Linux | [Site](https://mikeholp87.github.io/update-forge/) · [Code](https://github.com/mikeholp87/update-forge) |
| **Aegis VPN** | WireGuard client with a verified kill switch and DNS and IPv6 leak checks. Bring your own server. Pre-alpha. | Linux, Windows in progress | [Site](https://mikeholp87.github.io/aegis-vpn/) · [Code](https://github.com/mikeholp87/aegis-vpn) |
| **LedgerFlow** | Private, offline-first budgeting and double-entry bookkeeping. Encrypted vault, no account, no telemetry. | Linux, Windows | [Site](https://mikeholp87.github.io/ledgerflow/) · [Code](https://github.com/mikeholp87/ledgerflow) |
| **ExtentPilot** | Read-only file extent and fragmentation analyzer using FIEMAP. Early build. | Linux | [Site](https://mikeholp87.github.io/defrag-hdd-linux/) · [Code](https://github.com/mikeholp87/defrag-hdd-linux) |
| **msi-control-linux** | Hardware and power monitor for MSI NUC mini PCs: sensors, CPU and GPU state, power, NVMe health. Read-only. | Linux | [Site](https://mikeholp87.github.io/msi-control-linux/) · [Code](https://github.com/mikeholp87/msi-control-linux) |

Tasky, Luma Launcher, Restic Studio, Update Forge and Strata Editor install from the signed apt
repository. See the [apt page](https://mikeholp87.github.io/apt/) for the steps that add it.

## Tools and infrastructure

| Project | What it is |
| --- | --- |
| [Shortify](https://mikeholp87.github.io/shortify/) | Free AI clipper that turns long videos into vertical 9:16 YouTube Shorts, Reels and TikToks with face tracking and word-highlight captions. One Python script and agent skill. |
| [apt](https://github.com/mikeholp87/apt) | Signed apt repository for Tasky, Luma Launcher, Restic Studio and more Linux apps. Add it once, then `apt install` and `apt upgrade`. |
| [herdr-mods](https://github.com/mikeholp87/herdr-mods) | Custom mods for the Herdr desktop app, including a status bar readout of Codex and Claude Code plan usage. |

## Web projects

| Project | What it is |
| --- | --- |
| [seo-tool](https://github.com/mikeholp87/seo-tool) | SEO Scout, a free SEO analyzer for new websites. Scores 8 categories and gives actionable fixes. |
| [solar-business-directory](https://github.com/mikeholp87/solar-business-directory) | UK directory of BUS and MCS approved solar and heat pump installers, with lead capture and an installer portal. |
| [trading-app](https://github.com/mikeholp87/trading-app) | Alpaca trading app in JavaScript. |

<details>
<summary>Older iOS projects (2013 to 2014)</summary>

| Project | What it is |
| --- | --- |
| [Swiftris](https://github.com/mikeholp87/Swiftris) | Tetris entirely in Swift. |
| [MyCharityLife](https://github.com/mikeholp87/MyCharityLife) | Social charity giving platform. |
| [Giving-Tree](https://github.com/mikeholp87/Giving-Tree) | Find charities in your area. |
| [FoTacts](https://github.com/mikeholp87/FoTacts) | Changing the way you meet. |
| [Entre](https://github.com/mikeholp87/Entre) | Coworking space subscription app. |
| [DoStuff-Media](https://github.com/mikeholp87/DoStuff-Media) | Find fun events nearby with the DoStuff Media API. |
| [Carvoyant](https://github.com/mikeholp87/Carvoyant) | Talk to an OBD car device. |
| [MamaLingua](https://github.com/mikeholp87/MamaLingua) | Learn a foreign language. |
| [QRScanner](https://github.com/mikeholp87/QRScanner) | Basic QR scanner app. |
| [BLEDevice](https://github.com/mikeholp87/BLEDevice) | CC2541 SensorTag app. |

</details>

## Build locally

```bash
# Needs GitHub CLI authenticated enough to read public user repos, plus jq and curl.
bash build.sh
# Output lands in _site/
python3 -m http.server 4173 --directory _site
```

## Links

- Website and build videos: [ai-automation-station.com](https://www.ai-automation-station.com/)
- Project hub: [mikeholp87.github.io](https://mikeholp87.github.io/)
- All repositories: [github.com/mikeholp87](https://github.com/mikeholp87?tab=repositories)

Most projects are MIT licensed. Aegis VPN is MIT or Apache-2.0. The hub page always has the current
public set.
