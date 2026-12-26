<div align="center">

<img src="logo.png" width="128" alt="">

# BariStoreTV

Open-source apps for your Apple TV, installed from your iPhone.<br>A module for [BariStore](https://github.com/barismd/BariStore) 1.7.0 or later.

**[Download](https://github.com/barismd/BariStoreTV/releases/latest/download/BariStoreTV.bsm)**

</div>

<details>
<summary><b>Apps (23)</b></summary>
<br>

| | App | For | tvOS |
| --- | --- | --- | --- |
| <img src="icons/tvcontainer.png" width="32" alt=""> | [TVContainer](https://github.com/hubzzzgr/TVContainer) | Runs other apps inside itself, past the three-app limit | 17.0 |
| <img src="icons/streamyfin.png" width="32" alt=""> | [Streamyfin](https://github.com/streamyfin/streamyfin) | Your Jellyfin server | 16.4 |
| <img src="icons/moonfin.png" width="32" alt=""> | [Moonfin](https://github.com/Moonfin-Client/Moonfin-Core) | Your Jellyfin server | 18.0 |
| <img src="icons/plezy.png" width="32" alt=""> | [Plezy](https://github.com/edde746/plezy) | Your Plex, Jellyfin or Emby server (beta) | 18.0 |
| <img src="icons/plozz.png" width="32" alt=""> | [Plozz](https://github.com/brandomoore/Plozz) | Jellyfin, Plex, Emby, network shares and IPTV | 18.0 |
| <img src="icons/nuvio.png" width="32" alt=""> | [Nuvio](https://github.com/bobsupra/NuvioTVOS) | Films and series from your add-ons | 18.0 |
| <img src="icons/vortx.png" width="32" alt=""> | [VortX](https://github.com/VortXTV/VortX) | Your add-ons and media servers (beta) | 18.0 |
| <img src="icons/origin.png" width="32" alt=""> | [Origin](https://github.com/betterstremio/origin) | Your Stremio or Nuvio account | 15.0 |
| <img src="icons/yattee.png" width="32" alt=""> | [Yattee](https://github.com/yattee/yattee) | Video player that respects your privacy (beta) | 18.0 |
| <img src="icons/reacttube.png" width="32" alt=""> | [ReactTube](https://github.com/Duell10111/ReactTube) | YouTube | 16.4 |
| <img src="icons/aeriotv.png" width="32" alt=""> | [AerioTV](https://github.com/jonzey231/AerioTV) | Live TV from Dispatcharr, Xtream Codes or M3U | 18.0 |
| <img src="icons/m3u-tv.png" width="32" alt=""> | [m3u tv](https://github.com/m3ue/m3u-tv) | Your M3U Editor server | 15.0 |
| <img src="icons/beeb.png" width="32" alt=""> | [Beeb](https://github.com/usefulappmaker/Beeb-public) | BBC, in the UK | 17.0 |
| <img src="icons/telly.png" width="32" alt=""> | [Telly](https://github.com/usefulappmaker/Telly-public) | BBC, ITV, Channel 4, Channel 5 and U, in the UK | 17.0 |
| <img src="icons/bilibili.png" width="32" alt=""> | [BilibiliLive](https://github.com/yichengchen/ATV-Bilibili-demo) | Bilibili | 16.0 |
| <img src="icons/enji.png" width="32" alt=""> | [Enji](https://github.com/MCDFsteve/Enji) | NetEase Cloud Music | 18.0 |
| <img src="icons/moviepilot.png" width="32" alt=""> | [MoviePilot-TV](https://github.com/CHANTXU64/MoviePilot-TV) | Your MoviePilot server, in Chinese | 18.0 |
| <img src="icons/retroarch.png" width="32" alt=""> | [RetroArch](https://github.com/libretro/RetroArch) | Emulators for many consoles (417 MB) | 11.0 |
| <img src="icons/provenance.png" width="32" alt=""> | [Provenance](https://github.com/Provenance-Emu/Provenance) | Emulators for many consoles (782 MB) | 17.6 |
| <img src="icons/mame4ios.png" width="32" alt=""> | [MAME4iOS](https://github.com/yoshisuga/MAME4iOS) | Arcade games, last updated in 2022 | 13.4 |
| <img src="icons/2ship.png" width="32" alt=""> | [2 Ship 2 Harkinian](https://github.com/linkzenic/2ship2harkinian-Ports) | Majora's Mask, from your own copy | 15.0 |
| <img src="icons/nightjar.png" width="32" alt=""> | [Nightjar](https://github.com/RamazanKara/nightjar) | Your PC's games, from Sunshine or Apollo | 17.0 |
| <img src="icons/cloudnow.png" width="32" alt=""> | [CloudNow](https://github.com/owenselles/CloudNow) | GeForce NOW | 26.2 |

Each app comes straight from its own project, unchanged. Emulators need your own games.

</details>

## Install

1. In BariStore open **Options › Modules › Module repositories › Community Modules** and add **BariStoreTV**.
2. On the Apple TV open **Settings › Remotes and Devices › Remote App and Devices**.
3. In the module's settings tap **Pair an Apple TV** and type the code the TV shows.
4. On the Apple TV turn on **Settings › Privacy & Security › Developer Mode**.
5. Choose an app, or add your own tvOS IPA, and tap **Install on Apple TV**.

Keep both devices on the same Wi-Fi.

## Refresh

With a free Apple ID, apps stop after 7 days. Open your Apple TV in **My Apps** and tap **Refresh all**, or let a Shortcut do it, also while the iPhone is locked:

1. In BariStore open **Options › Modules › BariStoreTV** and turn on **Run without asking**.
2. In Shortcuts create an **Automation** (Time of Day, or your home Wi-Fi) and choose **Run Immediately**.
3. Add a-Shell's **Execute Long Command** with the line below. Below iOS 27 use **Execute Command** and set **Open the app** to **Yes**.

```sh
baristore refresh io.github.barismd.baristoretv
```

The Apple TV must be on and on the same Wi-Fi. Version 1.1.0 removed the old command `baristore module io.github.barismd.baristoretv refresh`: change it in your Shortcuts.

<details>
<summary><b>Build and verify</b></summary>
<br>

`python3 build.py` packs an unsigned module. `python3 check.py` checks that every listed IPA is still there and unchanged.

Releases are signed. The key's fingerprint is `e3b894247f01807999c285b62ceac7bc12f00a530a84e88714d76c940da2303a`.

RetroArch, MAME4iOS and BilibiliLive have no fixed SHA-256, so BariStore cannot compare their downloads with one.

</details>

[MIT](LICENSE). The apps, their names and their icons belong to their own projects. Not affiliated with Apple.
