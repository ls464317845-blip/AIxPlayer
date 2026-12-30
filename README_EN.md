<div align="center">

# AIxPlayer

<h3>Turn the videos on your drives and NAS into your own private short-video feed</h3>

<p>
  <a href="https://github.com/youppos/AIxPlayer/stargazers">
    <img src="https://img.shields.io/badge/⭐_Enjoying_it%3F_Star_this_repo_to_support_development-f59e0b?style=for-the-badge" alt="Star AIxPlayer" />
  </a>
</p>

<p>
  <a href="https://github.com/youppos/AIxPlayer/stargazers"><img src="https://img.shields.io/github/stars/youppos/AIxPlayer?style=flat-square&color=0ea5e9" alt="GitHub Stars" /></a>&nbsp;<a href="https://github.com/youppos/AIxPlayer/releases/latest"><img src="https://img.shields.io/github/downloads/youppos/AIxPlayer/total?style=flat-square&color=10b981" alt="GitHub Downloads" /></a>&nbsp;<a href="https://github.com/youppos/AIxPlayer/releases/latest"><img src="https://img.shields.io/github/v/release/youppos/AIxPlayer?style=flat-square&color=6366f1" alt="Release" /></a>&nbsp;<a href="LICENSE"><img src="https://img.shields.io/badge/License-GPLv3-64748b?style=flat-square" alt="License: GPL v3" /></a>
</p>

<p>English · <a href="README.md">简体中文</a></p>

<p><strong>AIxPlayer</strong> is a free, open-source, ad-free, offline-first <strong>TikTok-style local video player</strong> for Android, iOS, and desktop. No media server setup required — browse your device gallery, custom local folders, LAN <strong>SMB / WebDAV</strong> NAS shares, and M3U feeds with instant <strong>vertical swipe playback</strong>, privacy lock, built-in sniffing downloads, duplicate cleanup, and local AI tagging &amp; semantic search.</p>

<br />

<table>
  <tr>
    <td width="33%" align="center" valign="top">
      <h4>📂 Multi-Source</h4>
      <sub>Device gallery / custom folders<br />SMB · WebDAV · M3U feeds</sub>
    </td>
    <td width="33%" align="center" valign="top">
      <h4>📱 TikTok-Style Feed</h4>
      <sub>Instant swipe playback<br />Sequential / Shuffle / Smart</sub>
    </td>
    <td width="33%" align="center" valign="top">
      <h4>🧹 Cleanup & Dedup</h4>
      <sub>Duplicate detection · Cold files<br />Trash bin safety · Easy restore</sub>
    </td>
  </tr>
  <tr>
    <td width="33%" align="center" valign="top">
      <h4>🔒 Privacy First</h4>
      <sub>Background blur · Anti-screenshot<br />PIN / Biometric lock · Hidden folders</sub>
    </td>
    <td width="33%" align="center" valign="top">
      <h4>⬇️ Sniff & Download</h4>
      <sub>Built-in sniffing browser<br />Multi-threaded · Resumable</sub>
    </td>
    <td width="33%" align="center" valign="top">
      <h4>🤖 AI Tagging & Search</h4>
      <sub>Auto tags · Semantic search<br />Viewing statistics report</sub>
    </td>
  </tr>
</table>

<p><code>No Ads</code> · <code>Virus-Free</code> · <code>Data Stays Local</code></p>

<p><a href="https://www.bilibili.com/video/BV1DdU9z5Eh4/">▶ Watch Video Demo on Bilibili</a></p>

</div>

<br />

## Screenshots

<p align="center">
  <sub>Swipe Feed · Playback & Cast · Long-Press Menu · 5-Level Edge Speed</sub><br />
  <img src="docs/media/showcase_feed.png" width="100%" alt="AIxPlayer Feed & Playback Controls" />
</p>
<p align="center">
  <sub>Local Library & Hidden Folders · Network Library · Video Detection · Sniffed Sheet</sub><br />
  <img src="docs/media/showcase_library_browser.png" width="100%" alt="AIxPlayer Library & Sniffing Browser" />
</p>
<p align="center">
  <sub>Downloads & Cache Tasks · Themes & Privacy · Playback & Cache Settings · Stats & Local AI</sub><br />
  <img src="docs/media/showcase_settings.png" width="100%" alt="AIxPlayer Downloads & Settings" />
</p>

<br />

## Community

<table>
  <tr>
    <td width="168" align="center">
      <img src="docs/media/qq_group_qr.jpg" width="150" alt="AIxPlayer official QQ group QR code" />
    </td>
    <td>
      <h3>AIxPlayer Official QQ Group</h3>
      <p>Group ID: <code>1080525648</code></p>
      <p>Join to report bugs, share NAS / WebDAV setups, or suggest new features.</p>
    </td>
  </tr>
</table>

<br />

## Features at a Glance

<table>
  <tr>
    <td width="50%" valign="top">
      <h4>🔒 Privacy & Discretion</h4>
      <ul>
        <li>No ads, no telemetry, data stays on device</li>
        <li>Auto blur when backgrounded + anti-screenshot</li>
        <li>PIN / biometric unlock, autoplay off by default</li>
        <li>Credentials encrypted by system Keystore / Keychain</li>
      </ul>
    </td>
    <td width="50%" valign="top">
      <h4>📂 Multi-Source Playback</h4>
      <ul>
        <li>Full device gallery + custom folders, auto dedup</li>
        <li>Smooth seeking on LAN SMB shares</li>
        <li>WebDAV 16-level deep scan, OpenList compatible</li>
        <li>M3U / JSON subscription feeds</li>
      </ul>
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <h4>📱 TikTok-Style Feed</h4>
      <ul>
        <li>Instant swipe playback with low memory use</li>
        <li>Sequential / loop / shuffle / smart recommendations</li>
        <li>Hold-to-speed with slide-down lock, thick scrubber</li>
        <li>Brightness, 200% volume boost, pinch-to-zoom</li>
      </ul>
    </td>
    <td width="50%" valign="top">
      <h4>⬇️ Sniffing & Downloads</h4>
      <ul>
        <li>Via-style browser with AdBlock + user scripts</li>
        <li>Duplicate streams merged, duration & size estimated</li>
        <li>Multi-threaded segmented, resumable downloads</li>
        <li>Temporary cache kept apart from permanent downloads</li>
      </ul>
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <h4>🗂️ Library & Storage Cleanup</h4>
      <ul>
        <li>Folder / grid / compact / list views</li>
        <li>Two-level category & tag system</li>
        <li>Trash bin to prevent accidental deletion</li>
        <li>Cold large file & duplicate video cleaner</li>
      </ul>
    </td>
    <td width="50%" valign="top">
      <h4>🤖 AI Recognition & Scraping</h4>
      <ul>
        <li>Ollama / LM Studio / vLLM / Gemini support</li>
        <li>.nfo → TMDB → AI three-tier tagging pipeline</li>
        <li>Semantic search: find videos with one sentence</li>
        <li>Clickable viewing statistics report</li>
      </ul>
    </td>
  </tr>
  <tr>
    <td colspan="2" align="center">
      🎨 10 curated themes &nbsp;·&nbsp; 🌍 100 languages &nbsp;·&nbsp; ⭐ Custom favorite icons &nbsp;·&nbsp; 💻 Phone / tablet / desktop layouts
    </td>
  </tr>
</table>

<br />

## Download & Releases

- Android: [Latest version](https://github.com/youppos/AIxPlayer/releases/latest) (`AIxPlayer-v*-arm64-v8a.apk`, Android 7.0+, signed for in-place upgrade)
- iOS (Beta · Unsigned): [Latest version](https://github.com/youppos/AIxPlayer/releases/latest) (`AIxPlayer-v*-ios-unsigned.ipa`, `arm64`, iOS 15.0+, verified on iPhone 14 Pro Max · iOS 26.3.1)
  - Signing duration: Free Apple ID sideloading (Sideloadly / AltStore / SideStore) lasts 7 days; re-signing keeps all in-app data and videos intact. SideStore supports on-device Wi-Fi renewal after initial pairing. Devices on iOS 15.0–16.6.1 / 16.7 RC / 17.0 can install permanently with TrollStore.
  - First launch: Trust the certificate in Settings → General → VPN & Device Management. On iOS 16+, enable Settings → Privacy & Security → Developer Mode and reboot once.
- China mirror: Join the QQ group (`1080525648`) above for the latest APK in group files.
- Automated builds: pushing a `v*` tag triggers [.github/workflows/build-apk.yml](.github/workflows/build-apk.yml) for code generation, analysis, tests, signed Release build, and SHA-256 checksums. The unsigned iOS IPA is built manually via [.github/workflows/build-ios.yml](.github/workflows/build-ios.yml).

## Local Development

See [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md) and [AGENTS.md](AGENTS.md) for architecture details.

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter analyze
flutter test --no-pub --concurrency=1
# Quick UI preview with built-in demo data
flutter run -d chrome
```

## Contributing

Bug reports, feedback, translation fixes, and feature ideas are welcome. Please read [CONTRIBUTING.md](CONTRIBUTING.md) and open an [Issue](https://github.com/youppos/AIxPlayer/issues).

## License

This project is dual-licensed under GPLv3 and a Commercial License:

- Open source (personal / free use): licensed under [GNU GPL v3.0](LICENSE). You may freely use, study, modify, and distribute this project, provided that derivative works or distributed apps are also open-sourced under GPL-3.0.
- Commercial license: for closed-source commercial integration or dedicated support, contact `youppos` via [GitHub Issues](https://github.com/youppos/AIxPlayer/issues).
