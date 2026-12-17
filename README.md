# AIxPlayer

[English](README_EN.md) | **简体中文**

[![GitHub Stars](https://img.shields.io/github/stars/youppos/AIxPlayer?style=flat)](https://github.com/youppos/AIxPlayer/stargazers)
[![GitHub Downloads](https://img.shields.io/github/downloads/youppos/AIxPlayer/total)](https://github.com/youppos/AIxPlayer/releases/latest)
[![License: GPL v3](https://img.shields.io/badge/License-GPLv3-blue.svg)](LICENSE)

开源、隐私优先、跨平台（Android / iOS / 平板 / 桌面 / Web 预览）的本地与局域网 NAS 短视频滑动播放器。支持像刷抖音一样流畅浏览本地文件夹、局域网 SMB / WebDAV 与网络订阅源中的大体积视频，内置 Via 风格视频嗅探浏览器、断点续传下载器、防误删待清理箱、冷热与重复视频瘦身助手、防社死隐私保护及混合 AI 识片/搜片/推荐引擎。

## 界面演示

| 沉浸刷片流 | 统一资源库 | 内置嗅探浏览器 | 主题统计与 AI 设置 |
| :---: | :---: | :---: | :---: |
| <img src="docs/media/feed_swipe.gif" width="200"/> | <img src="docs/media/library.gif" width="200"/> | <img src="docs/media/browser.gif" width="200"/> | <img src="docs/media/settings.gif" width="200"/> |

## 核心特性

- **隐私优先与防社死保护**：
  - 无广告、无遥测、无强制公网上传；SMB / WebDAV 密码、TMDB Key 与 AI Key 均通过系统级 Keystore / Keychain 加密存储。
  - 切后台自动暂停并覆盖全屏高斯模糊隐私遮罩，Android 原生支持 `FLAG_SECURE` 防截屏与多任务卡片偷窥。
  - 支持应用 PIN 码与指纹/面容（`local_auth`）解锁；支持自定义**默认启动页面**，且进入刷片默认关闭自动播放以防公共场合社死。
- **全能多数据源直连**：
  - **本地媒体库**：全机 MediaStore 扫描 + 自定义本地目录递归扫描（自动过滤隐藏目录与 `.swipe_trash`，兼容 Android 11+ Scoped Storage 与物理 URI 自动去重）。
  - **局域网 SMB v2/v3 直连**：内置 `127.0.0.1` 随机端口 + Token 校验的本地 HTTP `Range` 流式代理（完整支持 `200`/`206`/`416`），让 `media_kit`（`libmpv`）在移动端丝滑拖动进度条。
  - **WebDAV 与网络订阅**：支持 WebDAV 目录挂载，以及 M3U / M3U8 / JSON 网络订阅源。
- **抖音式沉浸刷片体验与 3 实例池防 OOM**：
  - 严格维护 `[prev, current, next]` 最多 3 个活跃播放器实例，划出窗口立即释放解码器内存，下一个视频静默预缓冲首帧。
  - **5 种播放模式**：顺序播放、列表循环、单片循环、无重复随机洗牌、**✨ 智能推荐**（本地 0 Token 偏好/完播率算分 + 24h AI 推荐池混排与推荐理由徽标）。
  - **全套手势与交互**：单击暂停/显示控件、双击自定义收藏图标、水平拖动进度 HUD、右侧长按上下拖动 `0.5x ~ 5.0x` 无级变速、双指缩放与平移；支持竖屏定时自动隐藏控件、底部可交互进度条、卡顿网速预估、后台听视频与无线投屏。
- **内置嗅探浏览器 & 缓存/下载双轨分离**：
  - **Via 风格极简浏览器**：顶部全宽胶囊地址栏 + 5 键底部工具栏与宫格菜单，内置 AdBlock 广告过滤、Via 用户脚本、书签分组（支持 Chrome Netscape HTML 导入/导出）及网页视频全屏横竖屏自适应切换。
  - **实时视频嗅探**：自动嗅探页面视频流，支持一键直连刷片播放、转存网络库或后台下载。
  - **缓存与永久下载隔离**：临时缓存（`network_video_cache/`）支持深度观看 / 均衡 / 即时 / 关闭策略与 LRU 淘汰，并支持一键秒转存为永久下载；永久下载写入系统公共 `Movies/AIxPlayer`（不受自动清理影响），支持 `.mp4` Range 断点续传与 `.m3u8`（含 fMP4 `#EXT-X-MAP`、`AES-128-CBC`）分片级断点续传，并联动 Android 前台服务保活。
- **统一资源库、两级标签体系与硬盘瘦身**：
  - 聚合「本地库 / 网络库」分库管理，支持 **4 种视图布局**（文件夹层级、双列海报网格、三列紧凑网格、详细列表）并分库记忆。
  - **「分类组 → 标签」两级体系**：内置 4 套模板与 AI 生成模板，支持颜色标记、批量新建/移动/合并/清理与按组或单标签筛选。
  - **隐私封面缓存**：`.nomedia` 隔离目录与 **500 MB LRU** 自动淘汰，兼容 `.trashed-` 文件及硬件缩略图提取。
  - **防误删与硬盘瘦身助手**：支持 `.swipe_trash/` 待清理箱或 Android 系统回收站（支持撤销、恢复与清空）；内置「冷门大文件 / 重复视频（精确重复 & 疑似同片）」双 Tab 清理助手，默认 0 预选并强制二次确认。
- **本地大模型（BYOK）与三级混合刮削**：
  - 兼容 Ollama / LM Studio / vLLM 与 Google AI Studio。
  - **三级刮削流水线**：优先读取 Kodi/Emby/MDCx `.nfo` 与本地海报 → 可选 TMDB 在线刮削 → 回退多模态 AI 关键帧识片与打标（支持严格限定 / 优先已有 / 自由生成 3 种策略）。
  - **✨ AI 跨库语义搜片**（意图解析 + 离线兜底 + 候选重排 + 一键连播）与**观影偏好/时长统计报告**。
- **精致主题与多语言适配**：
  - 内置 5 套 iOS / 暗黑精选主题、支持 **100 国语言**、自定义收藏图标，响应式适配手机端 4 Tab 磨砂底部导航栏与平板/桌面端侧边 `NavigationRail`。

## 架构说明

详细架构请参考 [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md) 与 [AGENTS.md](AGENTS.md)。

## 下载安装与自动发版（GitHub Releases）

- **直接下载安装包**：前往 [**GitHub Releases 最新版本**](https://github.com/youppos/AIxPlayer/releases/latest) 下载 `AIxPlayer-v*-arm64-v8a.apk`（适用于主流 64 位 Android 手机与平板，Android 7.0+）。
- **国内直连下载（蓝奏云）**：[v0.1.2 APK](https://wwauh.lanzouu.com/iap6B4k188na)（提取码：`1wmp`）。
- **云端自动构建与发布**：项目已配置 [.github/workflows/build-apk.yml](.github/workflows/build-apk.yml)，每当推送 `v*` 版本标签（或在 Actions 页面手动触发 `workflow_dispatch`），GitHub Actions 会自动在隔离环境中依次执行：
  1. `dart run build_runner build --delete-conflicting-outputs`
  2. `flutter analyze` 与 `flutter test`
  3. 使用正式签名证书构建 `arm64-v8a` Release APK，并自动发布到 GitHub Releases（附带 SHA-256 校验值）。

## 本地开发与验证

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter analyze
flutter test --no-pub --concurrency=1
# Windows 本机快速预览 UI（加载内置演示数据源）
flutter run -d chrome
```

## 参与贡献

非常欢迎任何形式的贡献（Bug 修复、新平台构建、测试补充、多语言校对或新功能提案）！请先阅读 [CONTRIBUTING.md](CONTRIBUTING.md)，也可以直接查看仓库中的 [`good first issue`](https://github.com/youppos/AIxPlayer/issues?q=is%3Aissue+is%3Aopen+label%3A%22good+first+issue%22) 认领任务。

## 开源协议与商业授权 / License

本项目采用 **GPLv3 + 商业双授权（Dual Licensing）** 模式：

- **开源协议（个人免费使用）**：本项目基于 [GNU General Public License v3.0 (GPL-3.0)](LICENSE) 开源。你可以免费使用、学习、修改和分发本项目，但任何基于本项目的修改、衍生作品或打包分发的应用，均须同样以 **GPL-3.0** 协议开源并公开完整源代码。
- **商业授权（Commercial License）**：如企业或个人希望将本项目集成到**闭源商业应用**中、规避 GPL-3.0 的开源传染义务，或需要专属商业支持与定制，请通过本仓库 [Issues](https://github.com/youppos/AIxPlayer/issues) 联系作者（`youppos`）获取商业授权。
