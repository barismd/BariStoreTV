<p align="center"><img src="logo.png" width="140" alt="BariStoreTV"></p>
<h1 align="center">BariStoreTV</h1>
<p align="center">Open-source apps for your Apple TV, installed from your iPhone.<br>A module for <a href="https://github.com/barismd/BariStore">BariStore</a>. No computer needed.</p>

- **23 apps in one list.** Every one is open source and comes straight from its own project.
- **Your own IPA files too.** One that is not made for Apple TV is refused before anything is signed.
- **Refresh from the iPhone.** With one tap, or asked by itself when you get home.

## Install

You need [BariStore](https://github.com/barismd/BariStore) 1.6.8 or later.

1. In BariStore open **Options › Modules › Module repositories › Community Modules** and choose **BariStoreTV**.
   Or download [BariStoreTV.bsm](https://github.com/barismd/BariStoreTV/releases/latest/download/BariStoreTV.bsm) and add it with **Add module › From Files**.
2. On the Apple TV open **Settings › Remotes and Devices › Remote App and Devices** and stay there.
3. In BariStore open **Options › Modules › BariStoreTV › Pair an Apple TV** and type the code the TV shows.
4. On the Apple TV turn on **Settings › Privacy & Security › Developer Mode**.
5. Choose an app and tap **Install on Apple TV**.

Both devices must be on the same Wi-Fi.

## Refresh when you get home

Apps signed with a free Apple ID stop after 7 days. A Shortcuts automation can offer to refresh them when the iPhone joins your Wi-Fi.

1. Open **Shortcuts › Automation › New Automation › Wi-Fi**, choose your network at home and **Run Immediately**.
2. Add the a-Shell action **Execute Command** with this command, and under **Show More** set **Open the app** to **Yes**.

```sh
baristore module io.github.barismd.baristoretv refresh
```

BariStore opens and asks. Tap **Continue**. The Apple TV must be on. The same guide is in the module's **News**.

## Apps

### Watch and listen

| | App | What it does | tvOS | Licence |
| --- | --- | --- | --- | --- |
| <img src="icons/streamyfin.png" width="40" alt=""> | [Streamyfin](https://github.com/streamyfin/streamyfin) | Plays the films, series and live TV of your own Jellyfin server. | 16.4 | MPL-2.0 |
| <img src="icons/moonfin.png" width="40" alt=""> | [Moonfin](https://github.com/Moonfin-Client/Moonfin-Core) | A polished client for your own Jellyfin server. | 18.0 | GPL-3.0 |
| <img src="icons/plezy.png" width="40" alt=""> | [Plezy](https://github.com/edde746/plezy) | Plays your own Plex, Jellyfin or Emby server. This is a beta: the project has no finished Apple TV version yet. | 18.0 | GPL-3.0 |
| <img src="icons/plozz.png" width="40" alt=""> | [Plozz](https://github.com/brandomoore/Plozz) | One library from Jellyfin, Plex, Emby, network shares and IPTV, made for Apple TV. | 18.0 | GPL-3.0 |
| <img src="icons/nuvio.png" width="40" alt=""> | [Nuvio](https://github.com/bobsupra/NuvioTVOS) | Films and series from the add-ons you choose. It brings no content of its own. | 18.0 | GPL-3.0 |
| <img src="icons/vortx.png" width="40" alt=""> | [VortX](https://github.com/VortXTV/VortX) | One library for your own add-ons and media servers, in step on your other devices. It brings no content of its own. | 18.0 | GPL-3.0 |
| <img src="icons/origin.png" width="40" alt=""> | [Origin](https://github.com/betterstremio/origin) | A small, fast app for your Stremio or Nuvio account. It brings no content of its own. | 15.0 | GPL-3.0 |
| <img src="icons/yattee.png" width="40" alt=""> | [Yattee](https://github.com/yattee/yattee) | A video player that respects your privacy. Beta. | 18.0 | AGPL-3.0 |
| <img src="icons/reacttube.png" width="40" alt=""> | [ReactTube](https://github.com/Duell10111/ReactTube) | A YouTube player made for Apple TV. | 16.4 | GPL-3.0 |
| <img src="icons/aeriotv.png" width="40" alt=""> | [AerioTV](https://github.com/jonzey231/AerioTV) | Live TV with a programme guide from your own Dispatcharr, Xtream Codes or M3U service. | 18.0 | AGPL-3.0 |
| <img src="icons/m3u-tv.png" width="40" alt=""> | [m3u tv](https://github.com/m3ue/m3u-tv) | Plays the channels of your own M3U Editor server. | 15.0 | GPL-3.0 |
| <img src="icons/beeb.png" width="40" alt=""> | [Beeb](https://github.com/usefulappmaker/Beeb-public) | An independent BBC player with 4K HDR and live TV, for the United Kingdom. | 17.0 | GPL-3.0 |
| <img src="icons/telly.png" width="40" alt=""> | [Telly](https://github.com/usefulappmaker/Telly-public) | BBC, ITV, Channel 4, Channel 5 and U in one app, for the United Kingdom. | 17.0 | GPL-3.0 |
| <img src="icons/bilibili.png" width="40" alt=""> | [BilibiliLive](https://github.com/yichengchen/ATV-Bilibili-demo) | A Bilibili client for Apple TV. The project builds it anew without changing its version, so it always downloads the latest build. | 16.0 | GPL-2.0 |
| <img src="icons/enji.png" width="40" alt=""> | [Enji](https://github.com/MCDFsteve/Enji) | A light player for NetEase Cloud Music. | 18.0 | MIT |
| <img src="icons/moviepilot.png" width="40" alt=""> | [MoviePilot-TV](https://github.com/CHANTXU64/MoviePilot-TV) | Browse and play the library of your own MoviePilot server. In Chinese. | 18.0 | CC0-1.0 |

### Play

| | App | What it does | tvOS | Licence |
| --- | --- | --- | --- | --- |
| <img src="icons/retroarch.png" width="40" alt=""> | [RetroArch](https://github.com/libretro/RetroArch) | Emulators for many consoles in one app. Bring your own games. A large download. | 11.0 | GPL-3.0 |
| <img src="icons/provenance.png" width="40" alt=""> | [Provenance](https://github.com/Provenance-Emu/Provenance) | Emulators for consoles by Atari, Nintendo, Sega, Sony and others. Bring your own games. A very large download. | 17.6 | BSD-style |
| <img src="icons/mame4ios.png" width="40" alt=""> | [MAME4iOS](https://github.com/yoshisuga/MAME4iOS) | Arcade games with MAME 0.250. Bring your own games. The last version is from 2022. | 13.4 | GPL-2.0 |
| <img src="icons/2ship.png" width="40" alt=""> | [2 Ship 2 Harkinian](https://github.com/linkzenic/2ship2harkinian-Ports) | A native port of Majora's Mask. It needs a file made on a computer from your own copy of the game. | 15.0 | CC0-1.0 |
| <img src="icons/nightjar.png" width="40" alt=""> | [Nightjar](https://github.com/RamazanKara/nightjar) | Streams the games of your own PC from Sunshine, Apollo and other Moonlight hosts. | 17.0 | GPL-3.0 |
| <img src="icons/cloudnow.png" width="40" alt=""> | [CloudNow](https://github.com/owenselles/CloudNow) | Plays your GeForce NOW library with a controller. | 26.2 | MIT |

### Tools

| | App | What it does | tvOS | Licence |
| --- | --- | --- | --- | --- |
| <img src="icons/tvcontainer.png" width="40" alt=""> | [TVContainer](https://github.com/hubzzzgr/TVContainer) | Runs other Apple TV apps inside itself, so they do not count towards the three apps of a free Apple ID. LiveContainer for tvOS. | 17.0 | AGPL-3.0 |

Some of these need your own server, account, add-ons or games.

## Good to know

- A free Apple ID allows three apps on a device at a time and ten new App IDs in seven days. An app with an extension uses more than one.
- BariStoreTV hosts no apps and changes nothing in them. BariStore checks a download against its SHA-256. RetroArch, MAME4iOS and BilibiliLive have none, because their projects publish no fixed one.
- [check.py](check.py) looks every week whether the listed files are still there and unchanged.
- Each app belongs to its own project, and so do its name and icon. BariStoreTV is not affiliated with them or with Apple.

## Build

```sh
python3 build.py
```

This packs [module.json](module.json), [apps.json](apps.json) and [assets](assets) into an unsigned `BariStoreTV.bsm`. The module's only program is [refresh.wat](assets/refresh.wat). It asks BariStore to refresh the paired Apple TVs and can do nothing else.

Releases are signed. The fingerprint of the signing key is

```
e3b894247f01807999c285b62ceac7bc12f00a530a84e88714d76c940da2303a
```

An app is missing or has a new version? [Open an issue](https://github.com/barismd/BariStoreTV/issues). It must be open source, and its project must publish an Apple TV IPA.

## Licence

[MIT](LICENSE), for BariStoreTV itself.
