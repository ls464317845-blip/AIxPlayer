# AIxPlayer

**English** | [简体中文](README_ZH.md)

[![GitHub Stars](https://img.shields.io/github/stars/youppos/AIxPlayer?style=flat)](https://github.com/youppos/AIxPlayer/stargazers)
[![GitHub Downloads](https://img.shields.io/github/downloads/youppos/AIxPlayer/total)](https://github.com/youppos/AIxPlayer/releases/latest)
[![License: GPL v3](https://img.shields.io/badge/License-GPLv3-blue.svg)](LICENSE)

An open-source, offline-first, privacy-focused cross-platform (Android / iOS / Tablet / Desktop / Web preview) TikTok-style vertical video player for local storage and LAN NAS (SMB / WebDAV). Swipe smoothly through large videos from local folders, SMB v2/v3 shares, WebDAV, and M3U/JSON subscriptions—with a built-in Via-style video-sniffing browser, resumable downloader, anti-accidental-deletion trash bin, duplicate/cold-file storage cleaner, privacy protection, and BYOK local/cloud AI tagging & semantic search.

## Screenshots & Demos

| Swipe Feed | Unified Library | Sniffing Browser | Themes & AI Settings |
| :---: | :---: | :---: | :---: |
| <img src="docs/media/feed_swipe.gif" width="200"/> | <img src="docs/media/library.gif" width="200"/> | <img src="docs/media/browser.gif" width="200"/> | <img src="docs/media/settings.gif" width="200"/> |

## Key Features

- **Privacy-First & Shoulder-Surfing Protection**:
  - Zero ads, zero telemetry, no forced cloud uploads. SMB / WebDAV credentials, TMDB keys, and AI keys are encrypted via system Keystore / Keychain.
  - Automatically pauses and overlays a full-screen Gaussian blur mask when backgrounded; Android natively enables `FLAG_SECURE` to block screenshots and recent-apps previews.
  - Supports PIN and biometric (`local_auth`) lock, customizable default startup tab, and disables autoplay on feed entry by default.
- **Multi-Source Direct Playback**:
  - **Local Media Library**: Full-device MediaStore scan + recursive custom directory scanning (skips hidden folders and `.swipe_trash`, handles Android 11+ Scoped Storage and physical URI deduplication).
  - **LAN SMB v2/v3 Streaming**: Built-in `127.0.0.1` random-port + token-authenticated local HTTP `Range` proxy (`200`/`206`/`416`), enabling instant scrubbing on large NAS videos with `media_kit` (`libmpv`).
  - **WebDAV & Network Subscriptions**: WebDAV directory mounting and M3U / M3U8 / JSON subscription feeds.
- **TikTok-Style Swipe Feed & 3-Instance Anti-OOM Pool**:
  - Strictly maintains at most 3 active player instances `[prev, current, next]`, releasing decoder memory immediately on swipe-out while silently pre-buffering the next video's first frame.
  - **5 Playback Modes**: Sequential, List Loop, Single Loop, Non-repeating Shuffle, and **Smart Recommendations** (local zero-token preference/completion scoring + 24h AI recommendation mix with reason badges).
  - **Full Gesture Controls**: Tap to pause/toggle controls, double-tap custom favorite icon, horizontal drag seek HUD, right-edge hold & vertical drag for `0.5x–5.0x` stepless speed control, pinch-to-zoom & pan, interactive bottom scrubber, stall speed estimation, background audio, and casting.
- **Built-in Sniffing Browser & Dual-Track Cache/Download**:
  - **Via-Style Minimalist Browser**: Full-width capsule address bar, 5-button bottom toolbar, AdBlock filtering, user scripts, bookmark groups (Chrome Netscape HTML import/export), and adaptive fullscreen orientation.
  - **Real-Time Video Sniffing**: Detects media streams on web pages for instant swipe-feed playback, saving to the network library, or background downloading.
  - **Isolated Cache vs. Permanent Downloads**: Temporary cache (`network_video_cache/`) with configurable LRU policies and 1-tap promotion to permanent storage (`Movies/AIxPlayer`), supporting `.mp4` Range resume and `.m3u8` (including fMP4 `#EXT-X-MAP` & `AES-128-CBC`) segment-level resume with Android foreground service keep-alive.
- **Unified Library, Two-Level Tags & Storage Cleaner**:
  - Separate Local / Network library views with **4 remembered layouts** (Folder tree, 2-column poster grid, 3-column compact grid, Detailed list).
  - **Category Group -> Tag** hierarchy with 4 built-in templates, AI-generated templates, color labels, batch management, and filtering.
  - **Private Cover Cache**: `.nomedia`-isolated with **500 MB LRU** eviction and hardware thumbnail extraction.
  - **Safe Trash & Cleaner**: `.swipe_trash/` staging bin or Android system trash (undo/restore/empty), plus a dual-tab **Cold Large Files / Duplicate Videos** cleaner (0 pre-selected by default with mandatory double confirmation).
- **Local LLM (BYOK) & 3-Tier Hybrid Scraping**:
  - Compatible with Ollama / LM Studio / vLLM and Google AI Studio.
  - **3-Tier Pipeline**: Kodi/Emby/MDCx `.nfo` & local posters -> optional TMDB online scraping -> multimodal AI keyframe recognition & tagging.
  - **AI Cross-Library Semantic Search** and watch-time/preference statistics.
- **Themes & Localization**:
  - 5 curated iOS / dark themes, **100 languages**, custom favorite icons, and responsive layout (frosted 4-tab bottom bar on phones, `NavigationRail` on tablets/desktop).

## Architecture

See [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md) and [AGENTS.md](AGENTS.md) for detailed architecture notes.

## Download & CI/CD Releases

- **Direct APK Download**: Grab `AIxPlayer-v*-arm64-v8a.apk` from [**GitHub Releases**](https://github.com/youppos/AIxPlayer/releases/latest) (Android 7.0+, 64-bit).
- **China Mirror (Lanzou Cloud)**: [v0.1.2 APK](https://wwauh.lanzouu.com/iap6B4k188na) (Access code: `1wmp`).
- **Automated Cloud Builds**: [.github/workflows/build-apk.yml](.github/workflows/build-apk.yml) runs `build_runner`, `flutter analyze`, `flutter test`, and builds a signed `arm64-v8a` Release APK with SHA-256 checksums on every `v*` tag push.

## Local Development

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter analyze
flutter test --no-pub --concurrency=1
# Quick UI preview on Windows/Desktop with built-in demo data
flutter run -d chrome
```

## Contributing

Contributions are very welcome! Check out [CONTRIBUTING.md](CONTRIBUTING.md) and browse [`good first issue`](https://github.com/youppos/AIxPlayer/issues?q=is%3Aissue+is%3Aopen+label%3A%22good+first+issue%22) to get started.

## License

This project is dual-licensed under the **[GNU GPL v3.0](LICENSE)** and a **Commercial License**:

- **Open Source (Personal / Free Use)**: Licensed under [GNU GPL v3.0](LICENSE). You may freely use, study, modify, and distribute this project, provided that any derivative works or distributed applications are also open-sourced under GPL-3.0.
- **Commercial License**: For closed-source commercial integration, redistribution without GPL-3.0 obligations, or dedicated commercial support, please contact `youppos` via [GitHub Issues](https://github.com/youppos/AIxPlayer/issues).
